From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] various: remove superflous pname usage
Date: Thu, 04 Jun 2026 10:31:21 +0000
Message-ID: <516961.rc3355310082@nixpkgs.nixlore.dev>
In-Reply-To: <516961.patch.d9e5f047fe22@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev> <516961.patch.d9e5f047fe22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961#discussion_r3355310082
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dblatex/package.nix b/pkgs/by-name/db/dblatex/package.nix
> @@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
>    version = "0.3.12";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/dblatex/${pname}3-${version}.tar.bz2";
> +    url = "mirror://sourceforge/dblatex/dblatex3-${version}.tar.bz2";

this does seem to fix `dblatexFull` build after clearing the cache for `src`
