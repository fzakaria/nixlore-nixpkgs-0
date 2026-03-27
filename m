From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mutatormath: modernize
Date: Fri, 27 Mar 2026 22:40:24 +0000
Message-ID: <504235.rc3003548605@nixpkgs.nixlore.dev>
In-Reply-To: <504235.patch.c21eef3a3221@nixpkgs.nixlore.dev>
References: <504235@nixpkgs.nixlore.dev> <504235.patch.c21eef3a3221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504235#discussion_r3003548605
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mutatormath/default.nix b/pkgs/development/python-modules/mutatormath/default.nix
> @@ -4,14 +4,16 @@
>    fetchPypi,
>    defcon,
>    fontmath,
> +  pytestCheckHook,
> +  setuptools,
>    unicodedata2,
> -  fs,
> +  unittestCheckHook,

Neither `pytestCheckHook` or `unittestCheckHook` is used here :o
