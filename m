From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Sat, 15 Aug 2026 18:25:37 +0000
Message-ID: <505419.rc3789973648@nixpkgs.nixlore.dev>
In-Reply-To: <505419.rc3785519030@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev> <505419.rc3785519030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#discussion_r3789973648
X-GitHub-Login: sophronesis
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

stale comment from an older release, sorry - v0.9.14 ships a full tests dir. enabled the suite with `hypothesis` + `lua5_4` (lua tests self-skip without an interpreter): 893 passed, 1 skipped.

*drafted with Claude Code (claude-fable-5)*
