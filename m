From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-auditable: Refactor & clean-up, to by-name, 0.6.5 -> 0.7.2
Date: Fri, 05 Dec 2025 16:47:16 +0000
Message-ID: <464651.rc2593317378@nixpkgs.nixlore.dev>
In-Reply-To: <464651.patch.ed2d4c551b46@nixpkgs.nixlore.dev>
References: <464651@nixpkgs.nixlore.dev> <464651.patch.ed2d4c551b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464651#discussion_r2593317378
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -11,12 +11,14 @@
> [...]
> +  cargo-auditable,
>  }:
>  {
>    stdenv,
>    lib,
>    newScope,
>    callPackage,
> +  cargo-auditable,

doesn't this `cargo-auditable` shadow the other, making it useless?
