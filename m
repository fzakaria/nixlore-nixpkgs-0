From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cpsm: fix CMake 4 compatibility
Date: Sun, 12 Oct 2025 21:43:55 +0000
Message-ID: <451470.rc2424925952@nixpkgs.nixlore.dev>
In-Reply-To: <451470.patch.62a97e4be989@nixpkgs.nixlore.dev>
References: <451470@nixpkgs.nixlore.dev> <451470.patch.62a97e4be989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451470#discussion_r2424925952
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -898,20 +898,35 @@ assertNoAdditions {
> [...]
>        python3
>        boost
>        icu
>        ncurses
>      ];
> +    cmakeFlags = [
> +      # (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
> +    ];

```suggestion
```

leftover?
