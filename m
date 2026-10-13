From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: _2.9.0-unstable-2026-09-27 -> 2.9.1-unstable-2026-10-10
Date: Tue, 13 Oct 2026 22:17:04 +0000
Message-ID: <573736.rc4264633496@nixpkgs.nixlore.dev>
In-Reply-To: <573736.patch.abe020142fb6@nixpkgs.nixlore.dev>
References: <573736@nixpkgs.nixlore.dev> <573736.patch.abe020142fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573736#discussion_r4264633496
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -46,13 +46,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "far2l";
> -  version = "_2.9.0-unstable-2026-09-27";
> +  version = "_2.9.1-unstable-2026-10-10";

Probably we also should remove leading underscore from version, maybe this somehow prevented bot from updating the package, missed that somehow.
