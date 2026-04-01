From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base91: 0.1.0 -> 0.3.2
Date: Wed, 01 Apr 2026 09:19:11 +0000
Message-ID: <504523.rc3020849676@nixpkgs.nixlore.dev>
In-Reply-To: <504523.rc3020736704@nixpkgs.nixlore.dev>
References: <504523@nixpkgs.nixlore.dev> <504523.rc3020736704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504523#discussion_r3020849676
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
> @@ -1,38 +1,50 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "douzebis";
>      repo = "base91";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-Lx569OtNU0z884763FSByH0yXIq6GzeXyp5NVvMejco="; # update as needed
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-aul68hDvEriSOUAutJkboeP7rzLcZGC7va39GVqKmig=";

Fixed: the derivation is already at `version = "0.2.2"`. Will update the PR title/description to match.
