From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 11:58:08 +0000
Message-ID: <531744.rc3413253382@nixpkgs.nixlore.dev>
In-Reply-To: <531744.rc3413113905@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.rc3413113905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3413253382
X-GitHub-Login: toastal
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

Agreed, & lucky for you I already emailed the maker a few hours ago to see if they were actually open to the idea! 😂 My concern is since I did _not_ see a mailing list or email or any contributing/hacking/pitching-in docs, that they might prefer the source be open, but not contribution. If contribution is closed (we see more of this to combat “slop patches”), is it a good idea to keep such a patch in Nixpkgs (rather than say pointing to a fork)? It seems like such a patch might be just a couple of line to remove the restriction (& maybe set the stack max lower if needed).
