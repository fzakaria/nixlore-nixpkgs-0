From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.raylib-python-cffi.tests: fix the eval
Date: Sun, 18 Jan 2026 00:50:16 +0000
Message-ID: <480960.rc2701898026@nixpkgs.nixlore.dev>
In-Reply-To: <480960.rc2701848655@nixpkgs.nixlore.dev>
References: <480960@nixpkgs.nixlore.dev> <480960.rc2701848655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480960#discussion_r2701898026
X-GitHub-Login: MattSturgeon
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

Yeah, `inherit (foo) bar` and `bar = foo.bar` are exactly the same thing. I usually prefer the `inherit` style, but I try to avoid nitpicking such trivial details when I can restrain myself.
