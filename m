From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Sat, 15 Aug 2026 18:25:48 +0000
Message-ID: <505419.rc3789973974@nixpkgs.nixlore.dev>
In-Reply-To: <505419.rc3785523551@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev> <505419.rc3785523551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#discussion_r3789973974
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyprland-state/default.nix b/pkgs/development/python-modules/hyprland-state/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    hyprland-config
> +    hyprland-monitors
> +    hyprland-schema
> +    hyprland-socket
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +

enabled instead - suite is mocked, 152 passed.

*drafted with Claude Code (claude-fable-5)*
