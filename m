From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.7.3-unstable-2025-01-22 -> 3.7.5
Date: Mon, 03 Nov 2025 22:20:52 +0000
Message-ID: <446257.rc2488026691@nixpkgs.nixlore.dev>
In-Reply-To: <446257.patch.944905bbcd19@nixpkgs.nixlore.dev>
References: <446257@nixpkgs.nixlore.dev> <446257.patch.944905bbcd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446257#discussion_r2488026691
X-GitHub-Login: wegank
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

How about keeping `fetchFromGitHub` while dropping `leaveDotGit = true`?
