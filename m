From: "m0nhawk" <m0nhawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entire: 0.10.6 -> 0.11.3
Date: Wed, 23 Sep 2026 16:18:37 +0000
Message-ID: <565963.rc4084686456@nixpkgs.nixlore.dev>
In-Reply-To: <565963.rc4083051488@nixpkgs.nixlore.dev>
References: <565963@nixpkgs.nixlore.dev> <565963.rc4083051488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565963#discussion_r4084686456
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
> @@ -4,23 +4,24 @@
> [...]
> +  go_1_27,
>    stdenv,
>    writableTmpDirAsHomeHook,
>    nix-update-script,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +(buildGoModule.override { go = go_1_27; }) (finalAttrs: {

Thank you. Applied.
