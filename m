From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: add tools, use dexdump from androidenv
Date: Sun, 01 Mar 2026 04:29:20 +0000
Message-ID: <488153.rc2868407839@nixpkgs.nixlore.dev>
In-Reply-To: <488153.patch.c56c2b2571ad@nixpkgs.nixlore.dev>
References: <488153@nixpkgs.nixlore.dev> <488153.patch.c56c2b2571ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488153#discussion_r2868407839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
> @@ -163,6 +167,7 @@ python.pkgs.buildPythonApplication rec {
>    pythonPath = lib.filter (lib.meta.availableOn stdenv.hostPlatform) (

Please update the comment and remove dexdump
