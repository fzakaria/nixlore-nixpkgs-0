From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.raylib-python-cffi.tests: fix the eval
Date: Sat, 17 Jan 2026 10:58:25 +0000
Message-ID: <480960.rc2700936954@nixpkgs.nixlore.dev>
In-Reply-To: <480960.rc2700869881@nixpkgs.nixlore.dev>
References: <480960@nixpkgs.nixlore.dev> <480960.rc2700869881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480960#discussion_r2700936954
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
> @@ -52,6 +52,7 @@ buildPythonPackage (finalAttrs: {
>    passthru.tests = import ./passthru-tests.nix {
>      inherit writers;
>      raylib-python-cffi = finalAttrs.finalPackage;
> +    inherit (finalAttrs) src;

Sounds good. Switched to `raylib-python-cffi.src`.
