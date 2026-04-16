From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Thu, 16 Apr 2026 10:42:46 +0000
Message-ID: <510357.rc3092581207@nixpkgs.nixlore.dev>
In-Reply-To: <510357.rc3089632238@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.rc3089632238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3092581207
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1701,12 +1701,12 @@ final: prev: {
> [...]
> +    version = "0-unstable-2026-04-09";
>      src = fetchFromGitHub {
>        owner = "erooke";
>        repo = "blink-cmp-latex";
> -      rev = "3a958361e275bb5996e8393e7b2595b2f40c15ca";
> -      hash = "sha256-uL3yKHIE2VgQUYZIKl4PFOrccluywSI3ofhZaiUN5rg=";
> +      rev = "4f2910b98dabed17a1667ab806354faa8763098e";
> +      hash = "sha256-MlYg90l1UXNguQpCyfRVSi0hof+/jKAdoX/UnN/ZGwg=";

Fixed, added `blink-cmp` as a dependency of `blink-cmp-latex` (introduced [here](https://github.com/erooke/blink-cmp-latex/commit/f83aff3fd5760f6eefab9aba970137c19f8b7c39#diff-256c1a9695c781de0add2dc9fdad121ed12ebbaf918a1f8b7eedd2a65b89f151R1))
