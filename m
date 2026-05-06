From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.zha: 1.1.2 -> 1.3.0
Date: Wed, 06 May 2026 00:27:43 +0000
Message-ID: <515610.rc3192322577@nixpkgs.nixlore.dev>
In-Reply-To: <515610.patch.d67be04f96bf@nixpkgs.nixlore.dev>
References: <515610@nixpkgs.nixlore.dev> <515610.patch.d67be04f96bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515610#discussion_r3192322577
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
> @@ -50,7 +51,7 @@ buildPythonPackage rec {
>      cryptography
>      frozendict
>      jsonschema
> -    pyserial-asyncio-fast

Also remove from inputs.
