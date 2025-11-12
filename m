From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Wed, 12 Nov 2025 05:57:19 +0000
Message-ID: <459211.rc2516964294@nixpkgs.nixlore.dev>
In-Reply-To: <459211.rc2515977159@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.rc2515977159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2516964294
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -6,38 +6,45 @@
> [...]
> +  version = "2.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "containerd";
>      repo = "nerdctl";
> -    rev = "v${version}";
> -    hash = "sha256-GHFs8QvLcXu+DZ851TCLI7EVc9wMS5fRC4TYBXzyv3Q=";
> +    rev = "v${finalAttrs.version}";

:+1: Checked and applied in https://github.com/NixOS/nixpkgs/pull/459211/commits/f56d123f3d79c5d98d4f37f155a796b2f9a4e159
