From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Sat, 15 Aug 2026 18:25:49 +0000
Message-ID: <505419.rc3789973999@nixpkgs.nixlore.dev>
In-Reply-To: <505419.rc3785526095@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev> <505419.rc3785526095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#discussion_r3789973999
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprmod/package.nix b/pkgs/by-name/hy/hyprmod/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    hyprland-schema
> +    hyprland-socket
> +    hyprland-state
> +    pygobject3
> +    pygobject-stubs
> +  ];
> +
> +  # nixpkgs ships pygobject 3.54.5, upstream pyproject pins >=3.56.2

dropped. also tried enabling the test suite here, but it initializes GTK through pygobject and segfaults in the headless sandbox, so `doCheck = false` stays with an accurate comment.

*drafted with Claude Code (claude-fable-5)*
