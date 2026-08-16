From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff-full: init
Date: Sun, 16 Aug 2026 16:39:02 +0000
Message-ID: <549309.rc3792242598@nixpkgs.nixlore.dev>
In-Reply-To: <549309.rc3789759576@nixpkgs.nixlore.dev>
References: <549309@nixpkgs.nixlore.dev> <549309.rc3789759576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549309#discussion_r3792242598
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
> @@ -42,6 +42,10 @@ in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "groff";
>    version = "1.24.1";
> +  # TODO: On the next udpate remove the overrideAttrs from
> +  # pkgs/by-name/gr/groff-full/package.nix and uncomment
> +  # the next line:
> +  #__structuredAttrs = true;

Decided to target staging straight away to make things easier.
