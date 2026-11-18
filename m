From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_110{,-bin}: 1.10.12 -> 1.10.14
Date: Wed, 18 Nov 2026 00:00:59 +0000
Message-ID: <582143.rc4607446386@nixpkgs.nixlore.dev>
In-Reply-To: <582143.patch.dd67aee356ff@nixpkgs.nixlore.dev>
References: <582143@nixpkgs.nixlore.dev> <582143.patch.dd67aee356ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582143#discussion_r4607446386
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -105,7 +105,10 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      patchShebangs .
>    ''
> -  + lib.optionalString (lib.versionAtLeast version "1.11") ''
> +  + ''

Leave the comment part out side of the nix string to avoid rebuild of other version.
