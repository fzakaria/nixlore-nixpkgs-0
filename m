From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Fri, 14 Aug 2026 16:26:18 +0000
Message-ID: <505419.rc3785507499@nixpkgs.nixlore.dev>
In-Reply-To: <505419.patch.3ef8700d4438@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev> <505419.patch.3ef8700d4438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#discussion_r3785507499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyprland-schema/default.nix b/pkgs/development/python-modules/hyprland-schema/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "hyprland_schema" ];
> +
> +  # test_generate.py requires network access to fetch Hyprland source

Why not use our hyprland source? otherwise we can drop nativeCheckInputs entirely.
