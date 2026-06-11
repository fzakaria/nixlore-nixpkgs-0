From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.parsnip: 0.5.0 -> 0.6.0
Date: Thu, 11 Jun 2026 08:19:49 +0000
Message-ID: <530546.rc3394360633@nixpkgs.nixlore.dev>
In-Reply-To: <530546.patch.8a1085c128d5@nixpkgs.nixlore.dev>
References: <530546@nixpkgs.nixlore.dev> <530546.patch.8a1085c128d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530546#discussion_r3394360633
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsnip/default.nix b/pkgs/development/python-modules/parsnip/default.nix
> @@ -1,44 +1,58 @@
> [...]
> +  nativeCheckInputs = [
> +    ase
> +    gemmi
> +    pycifrw
> +    pytest-doctestplus
> +    pytestCheckHook
> +    sympy
> +  ];

Adding tests is not a modernization, please separate that to a separate commit.
