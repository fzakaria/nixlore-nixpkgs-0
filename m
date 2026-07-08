From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dpcontracts: fix tests
Date: Wed, 08 Jul 2026 10:46:04 +0000
Message-ID: <539321.rc3543282893@nixpkgs.nixlore.dev>
In-Reply-To: <539321.patch.2bb1c58eed9a@nixpkgs.nixlore.dev>
References: <539321@nixpkgs.nixlore.dev> <539321.patch.2bb1c58eed9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539321#discussion_r3543282893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
> @@ -25,7 +25,8 @@ buildPythonPackage {
>      substituteInPlace README.rst \
>        --replace-fail " PreconditionError" " dpcontracts.PreconditionError" \
>        --replace-fail " PostconditionError" " dpcontracts.PostconditionError" \
> -      --replace-fail ">>> class Counter:" $'>>> from dpcontracts import preserve\n    >>> class Counter:'
> +      --replace-fail ">>> class Counter:" $'>>> from dpcontracts import preserve\n    >>> class Counter:' \

We should maybe convert this to a patch
