From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 13:11:38 +0000
Message-ID: <531744.rc3413709765@nixpkgs.nixlore.dev>
In-Reply-To: <531744.rc3413113905@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.rc3413113905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3413709765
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

If you remove the comment and replace it with a link to `# https://git.sr.ht/~typeswitch/mirth/tree/main/item/src/mirth.h#L4-22`, LGTM
(personal maintainer notes don't belong in nixpkgs).
