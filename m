From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Fri, 14 Aug 2026 16:27:59 +0000
Message-ID: <505419.rc3785519030@nixpkgs.nixlore.dev>
In-Reply-To: <505419.patch.b77dd94a1c6e@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev> <505419.patch.b77dd94a1c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#discussion_r3785519030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyprland-config/default.nix b/pkgs/development/python-modules/hyprland-config/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "hyprland_config" ];
> +
> +  # tests try to collect from removed test dir

What do you mean?
