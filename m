From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Thu, 23 Oct 2025 14:23:24 +0000
Message-ID: <454333.rc2455330310@nixpkgs.nixlore.dev>
In-Reply-To: <454333.r3370236334@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.r3370236334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r2455330310
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -333,6 +333,16 @@ let
>          Please read https://www.visualstudio.com/license-terms/mt644918/ and enable this config if you accept.
>        '';
>      };
> +
> +    derivationPURLInheritance = mkOption {

I'd rather name it after what exactly we're allowing with this config, not what we're going to do with it. Someone who doesn't care about PURL might care about `src` getting evaluated. It could be something like `allowEvalSrcForMeta` or something less clunky.
