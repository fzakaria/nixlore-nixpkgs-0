From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 12:27:36 +0000
Message-ID: <531744.rc3413421721@nixpkgs.nixlore.dev>
In-Reply-To: <531744.rc3413113905@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.rc3413113905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3413421721
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    longDescription = ''
> +      Mirth is inspired by Forth, Joy, Haskell, Lisp, and monoidal category theory.
> +      Mirth compiles to C99.
> +    '';
> +    homepage = "https://git.sr.ht/~typeswitch/mirth";
> +    license = lib.licenses.bsd0;
> +    mainProgram = "mirth";
> +    # Even tho these are the platforms explicitly supported, I wouldn’t be

My concern with keeping patches like that in nixpkgs is: While lifting the restriction on unsupported platforms may be easy, other things could break in subtle ways for platforms that aren't officially supported upstream -- and that could be a maintenance burden.

If you have a patch which adds support for a system that you use yourself, and you're a maintainer of the package, then I think it should be fine.
But those are just my thoughts...
