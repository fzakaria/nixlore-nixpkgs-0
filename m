From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Thu, 06 Nov 2025 16:45:21 +0000
Message-ID: <444673.rc2499851092@nixpkgs.nixlore.dev>
In-Reply-To: <444673.patch.a16d05931dbd@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev> <444673.patch.a16d05931dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#discussion_r2499851092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
> @@ -24,15 +24,22 @@ python3Packages.buildPythonApplication rec {
>  
>    pythonRelaxDeps = [

At this point we can also just set it to true to relax everything
