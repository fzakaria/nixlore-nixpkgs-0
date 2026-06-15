From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] golazo: derivation improvements
Date: Mon, 15 Jun 2026 00:01:03 +0000
Message-ID: <530925.rc3410472541@nixpkgs.nixlore.dev>
In-Reply-To: <530925.rc3410359250@nixpkgs.nixlore.dev>
References: <530925@nixpkgs.nixlore.dev> <530925.rc3410359250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530925#discussion_r3410472541
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
> @@ -27,12 +27,13 @@ buildGoModule (finalAttrs: {
>      "-X github.com/0xjuanma/golazo/cmd.Version=v${finalAttrs.version}"
>    ];
>  
> -  __structuredAttrs = true;
> -
>    passthru.updateScript = gitUpdater {

Thanks for the review and suggestions! I done as you asked (https://github.com/NixOS/nixpkgs/pull/530925/changes/03a6e4d69064bc245e6fdf2ddf3e46abaf82da21) now keeps `__structuredAttrs` in place and I merely add `strictDeps` below it. Furthermore, I renamed the commit as you suggested. However, I looked in the git commit history for samples and it seems "Enable strictDeps" is the most common message, thus I used it too.
