From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-cmake: init at 0.2.29
Date: Tue, 08 Dec 2026 09:17:33 +0000
Message-ID: <465626.rc4838448160@nixpkgs.nixlore.dev>
In-Reply-To: <465626.patch.cd0d669397a6@nixpkgs.nixlore.dev>
References: <465626@nixpkgs.nixlore.dev> <465626.patch.cd0d669397a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465626#discussion_r4838448160
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-cmake/default.nix b/pkgs/development/python-modules/colcon-cmake/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pytestCheckHook
> +    scspell
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  disabledTestPaths = [
> +    # Skip the linter tests that require additional dependencies
> +    "test/test_flake8.py"

More dependencies shouldn't be a ko. criteria for disabling a test. Which dependencies are required?
