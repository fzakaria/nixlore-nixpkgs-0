From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prrte,pmix: 3.0.13 -> 4.1.0, 5.0.10 -> 6.1.0
Date: Sun, 05 Apr 2026 13:25:06 +0000
Message-ID: <506779.rc3036862289@nixpkgs.nixlore.dev>
In-Reply-To: <506779.patch.936f21e44c16@nixpkgs.nixlore.dev>
References: <506779@nixpkgs.nixlore.dev> <506779.patch.936f21e44c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506779#discussion_r3036862289
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmix/package.nix b/pkgs/by-name/pm/pmix/package.nix
> @@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      patchShebangs ./autogen.pl
>      patchShebangs ./config
> +    patchShebangs ./contrib
> +    patchShebangs ./src/util/convert-help.py

Same here.
