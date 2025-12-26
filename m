From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] fix pkgsMusl.stdenv without mass-rebuild
Date: Fri, 26 Dec 2025 15:25:26 +0000
Message-ID: <474358.rc2648371241@nixpkgs.nixlore.dev>
In-Reply-To: <474358.patch.893e5e74d2d6@nixpkgs.nixlore.dev>
References: <474358@nixpkgs.nixlore.dev> <474358.patch.893e5e74d2d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474358#discussion_r2648371241
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/musl-patches/0005-Fix-signatures-for-getenv-getopt.patch b/pkgs/development/tools/build-managers/gnumake/musl-patches/0005-Fix-signatures-for-getenv-getopt.patch
> @@ -0,0 +1,34 @@
> [...]
> +
> +Fixes
> +lib/fnmatch.c:124:14: error: conflicting types for 'getenv'; have 'char *(void)'
> +|   124 | extern char *getenv ();
> +|       |              ^~~~~~
> +
> +lib/fnmatch.c: Define parameters of getenv()
> +---

Would still be nice to put something here to link to where the patches came from.  I like to put a `Link: ` tag after the `---` but anything would be fine!
