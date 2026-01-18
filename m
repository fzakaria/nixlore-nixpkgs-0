From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.raylib-python-cffi.tests: fix the eval
Date: Sun, 18 Jan 2026 01:21:37 +0000
Message-ID: <480960.rc2701909990@nixpkgs.nixlore.dev>
In-Reply-To: <480960.rc2701848655@nixpkgs.nixlore.dev>
References: <480960@nixpkgs.nixlore.dev> <480960.rc2701848655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480960#discussion_r2701909990
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix b/pkgs/development/python-modules/raylib-python-cffi/passthru-tests.nix
> @@ -1,9 +1,9 @@
>  {
> -  src,
>    raylib-python-cffi,
>    writers,
>  }:
>  let
> +  src = raylib-python-cffi.src;

The idea is not to nitpick on this, just to know if there is some notable behavior! I do prefer the `inherit` style too, but this will go when the opportunity comes. I prefer to challenge my perception, in case i could be wrong :)
