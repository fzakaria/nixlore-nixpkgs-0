From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hylafax: Refine descriptions for Hylafax options
Date: Thu, 24 Sep 2026 17:42:37 +0000
Message-ID: <565913.rc4096637164@nixpkgs.nixlore.dev>
In-Reply-To: <565913.rc4084870162@nixpkgs.nixlore.dev>
References: <565913@nixpkgs.nixlore.dev> <565913.rc4084870162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565913#discussion_r4096637164
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
> @@ -299,14 +298,14 @@ in
> [...]
>      '';
>      faxcron.enable.frequency = mkOption {
>        type = nullOr nonEmptyStr;
>        default = null;
>        example = "daily";
>        description = ''
> -        purging old files from the spooling area with
> +        Purging old files from the spooling area with

As this is *not* a `mkEnableOption`, is should not just be the continuous form, but read "Purge old files from the...", as already stated before.

You can also write "Purges old files from the..." if you prefer the third-person present tense style over imperative style, but in any case I suggest to use the same style here that you also use in `faxqclean.enable.frequency`.
