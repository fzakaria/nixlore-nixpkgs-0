From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: 1.5.0 -> 1.5.0-unstable-2026-08-23
Date: Sun, 23 Aug 2026 19:47:29 +0000
Message-ID: <555822.rc3839431192@nixpkgs.nixlore.dev>
In-Reply-To: <555822.patch.7befe224f4bc@nixpkgs.nixlore.dev>
References: <555822@nixpkgs.nixlore.dev> <555822.patch.7befe224f4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555822#discussion_r3839431192
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guix/package.nix b/pkgs/by-name/gu/guix/package.nix
> @@ -38,20 +38,19 @@
>    storeDir ? "/gnu/store",
>    confDir ? "/etc",
>  }:
> +let
> +  rev = "bf8a5bce1bdbddc2a0097e153ef06210d637e398";
> +in

Remove this and use `finalAttrs.rev` instead.
