From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: add patch for CVE-2026-135167
Date: Sat, 28 Nov 2026 00:44:36 +0000
Message-ID: <593437.rc4724710451@nixpkgs.nixlore.dev>
In-Reply-To: <593437.rc4724444006@nixpkgs.nixlore.dev>
References: <593437@nixpkgs.nixlore.dev> <593437.rc4724444006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593437#discussion_r4724710451
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
> @@ -42,6 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "CVE-2026-135167";
> +      url = "https://github.com/LibRaw/LibRaw/commit/d270dbf557ff1f68757e1b93a84b91c3c1a13ce7.patch";
> +      hash = "sha256-pj2zKiJJcbdHmnrXIUOty+xthLTHmuMweDVFonzUVAw=";

Thx
