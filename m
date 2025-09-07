From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-devtools: init at 0.3.0
Date: Sun, 07 Sep 2025 19:30:35 +0000
Message-ID: <439272.rc2328815069@nixpkgs.nixlore.dev>
In-Reply-To: <439272.rc2328433425@nixpkgs.nixlore.dev>
References: <439272@nixpkgs.nixlore.dev> <439272.rc2328433425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439272#discussion_r2328815069
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-devtools/default.nix b/pkgs/development/python-modules/colcon-devtools/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    packaging
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov-stub
> +    scspell
> +    writableTmpDirAsHomeHook

Oh. `scspell` requires it.
