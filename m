From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansifilter: use GitLab src
Date: Thu, 04 Dec 2025 08:56:03 +0000
Message-ID: <467425.rc2588128575@nixpkgs.nixlore.dev>
In-Reply-To: <467425.patch.dde11588da01@nixpkgs.nixlore.dev>
References: <467425@nixpkgs.nixlore.dev> <467425.patch.dde11588da01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467425#discussion_r2588128575
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
> @@ -1,47 +1,46 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "ansifilter";
>    version = "2.22";
>  
> -  src = fetchurl {
> -    url = "http://www.andre-simon.de/zip/ansifilter-${version}.tar.bz2";

http://andre-simon.de/doku/highlight/en/highlight.html links to new gitlab account, so the new source should be trustworthy
