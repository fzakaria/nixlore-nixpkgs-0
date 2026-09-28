From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 12:56:03 +0000
Message-ID: <505237.rc4122380694@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4122380694
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-sim/package.nix b/pkgs/by-name/gz/gz-sim/package.nix
> @@ -0,0 +1,306 @@
> [...]
> +      qt6.qtdeclarative
> +      qt6.qtquick3d
> +    ];
> +
> +    nativeCheckInputs = [
> +      ctestCheckHook
> +      python3Packages.python
> +      python3Packages.gz-math

You're losing me here. Why you're using the python bindings for `gz-math` as `nativeCheckInputs` but, `gz-math` wich is a build dependency of this package, not as `nativeBuildInputs`?
