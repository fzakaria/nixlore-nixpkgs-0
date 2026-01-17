From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.raylib-python-cffi.tests: fix the eval
Date: Sat, 17 Jan 2026 23:46:35 +0000
Message-ID: <480960.rc2701848655@nixpkgs.nixlore.dev>
In-Reply-To: <480960.patch.77884b9c1b88@nixpkgs.nixlore.dev>
References: <480960@nixpkgs.nixlore.dev> <480960.patch.77884b9c1b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480960#discussion_r2701848655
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

More a curiosity question than anything, but would something like `inherit (raylib-python-cffi) src;` work or does it cause something weird to happen that I am unaware of?
