From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.phart: init at 1.1.4
Date: Thu, 02 Oct 2025 20:53:04 +0000
Message-ID: <446370.rc2400038539@nixpkgs.nixlore.dev>
In-Reply-To: <446370.patch.873d2209f99a@nixpkgs.nixlore.dev>
References: <446370@nixpkgs.nixlore.dev> <446370.patch.873d2209f99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446370#discussion_r2400038539
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phart/default.nix b/pkgs/development/python-modules/phart/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  disabledTestPaths = [
> +    # Many of the tests are stale
> +    "tests/test_cli.py"
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov

Can you try with `pytest-cov-stub`?
