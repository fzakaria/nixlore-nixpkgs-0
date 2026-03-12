From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triangle: init at 1.6
Date: Thu, 12 Mar 2026 12:13:57 +0000
Message-ID: <497588.rc2924216427@nixpkgs.nixlore.dev>
In-Reply-To: <497588.r3936061171@nixpkgs.nixlore.dev>
References: <497588@nixpkgs.nixlore.dev> <497588.r3936061171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497588#discussion_r2924216427
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/triangle/package.nix b/pkgs/by-name/tr/triangle/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "triangle";
> +  version = "1.6";
> +
> +  src = fetchzip {
> +    url = "http://www.netlib.org/voronoi/${finalAttrs.pname}.zip";

I feel like using `pname` here is not necessarily worth it, but I guess it's fine.
