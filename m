From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4; migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 07:57:26 +0000
Message-ID: <447375.rc2390222486@nixpkgs.nixlore.dev>
In-Reply-To: <447375.rc2390048112@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev> <447375.rc2390048112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375#discussion_r2390222486
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
> @@ -1,74 +1,61 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      swig
> +      cmake
> +      python
> +      pythonRecompileBytecodeHook
> +    ]
> +    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [

still need the pythonRecompileBytecodeHook, i am confused that pythonRecompileBytecodeHook is rarely used in nixpkgs.
