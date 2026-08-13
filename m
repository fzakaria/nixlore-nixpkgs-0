From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] stdenv: cleanups
Date: Thu, 13 Aug 2026 02:54:00 +0000
Message-ID: <551506.rc3772043234@nixpkgs.nixlore.dev>
In-Reply-To: <551506.patch.9f49ab4ceaa6@nixpkgs.nixlore.dev>
References: <551506@nixpkgs.nixlore.dev> <551506.patch.9f49ab4ceaa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551506#discussion_r3772043234
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -908,7 +901,19 @@ let
>                );
>          };
>        in
> -      derivationArg;
> +      derivationArg
> +      // (

We specifically avoided this to save the merge.
