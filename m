From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.7.3-unstable-2025-01-22 -> 3.7.5
Date: Sat, 13 Dec 2025 00:21:53 +0000
Message-ID: <446257.rc2615895253@nixpkgs.nixlore.dev>
In-Reply-To: <446257.rc2488026691@nixpkgs.nixlore.dev>
References: <446257@nixpkgs.nixlore.dev> <446257.rc2488026691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446257#discussion_r2615895253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sipp/package.nix b/pkgs/by-name/si/sipp/package.nix
> @@ -11,14 +11,11 @@
> [...]
> -    owner = "SIPp";
> -    repo = "sipp";
> -    rev = "464cf74c7321069b51c10f0c37f19ba16c2e7138";
> -    hash = "sha256-mloeBKgDXmsa/WAUhlDsgNdhK8dpisGf3ti5UQQchJ8=";
> -    leaveDotGit = true;
> +  version = "3.7.5";
> +
> +  src = fetchurl {

I think the only relevant change for us is the move of the include file. Can you please try building it from the git source? I think that should be easily possible.
