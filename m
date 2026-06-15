From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 11:33:31 +0000
Message-ID: <531744.rc3413113905@nixpkgs.nixlore.dev>
In-Reply-To: <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3413113905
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

suggestion: remove this comment and link to the source that errors for unsupported platforms.
I don't think a patch to add platform support should be applied in nixpkgs, as it could break in the future.
Platform support should be added upstream.
