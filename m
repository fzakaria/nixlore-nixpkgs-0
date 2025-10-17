From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {gpclient,gpauth}: add darwin support
Date: Fri, 17 Oct 2025 19:29:50 +0000
Message-ID: <452228.rc2441028197@nixpkgs.nixlore.dev>
In-Reply-To: <452228.rc2437997031@nixpkgs.nixlore.dev>
References: <452228@nixpkgs.nixlore.dev> <452228.rc2437997031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452228#discussion_r2441028197
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
> @@ -43,14 +46,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>        binary-eater
>        m1dugh
>      ];
> -    platforms = [
> -      "aarch64-linux"
> -      "x86_64-linux"
> -    ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Having some style guide is always better than not having any I think.  I'll open a PR and see what could be the consensus.
