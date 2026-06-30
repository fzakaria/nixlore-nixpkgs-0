From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isa-l: mark unbroken for aarch64-darwin and i686-linux
Date: Tue, 30 Jun 2026 08:24:02 +0000
Message-ID: <536654.rc3497256135@nixpkgs.nixlore.dev>
In-Reply-To: <536654.rc3497253243@nixpkgs.nixlore.dev>
References: <536654@nixpkgs.nixlore.dev> <536654.rc3497253243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536654#discussion_r3497256135
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isal/default.nix b/pkgs/development/python-modules/isal/default.nix
> @@ -60,5 +60,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/pycompression/python-isal";
>      license = lib.licenses.psfl;
>      maintainers = with lib.maintainers; [ hexa ];
> +    platforms = isa-l.meta.platforms;

Also, use `inherit`.
