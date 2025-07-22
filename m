From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dmsuite: init at 0.3.0
Date: Tue, 22 Jul 2025 14:43:31 +0000
Message-ID: <426180.rc2222781777@nixpkgs.nixlore.dev>
In-Reply-To: <426180.patch.126b37d7a379@nixpkgs.nixlore.dev>
References: <426180@nixpkgs.nixlore.dev> <426180.patch.126b37d7a379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426180#discussion_r2222781777
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmsuite/default.nix b/pkgs/development/python-modules/dmsuite/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    numpy
> +    scipy
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +

```suggestion

  # slight precision error
  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
    "test_cheb_scaled"
  ];

```
