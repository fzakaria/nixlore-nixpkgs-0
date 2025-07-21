From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.Slint.slint: init at 1.12.1
Date: Mon, 21 Jul 2025 16:31:50 +0000
Message-ID: <427177.rc2219693723@nixpkgs.nixlore.dev>
In-Reply-To: <427177.rc2219654150@nixpkgs.nixlore.dev>
References: <427177@nixpkgs.nixlore.dev> <427177.rc2219654150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427177#discussion_r2219693723
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/slint.slint/default.nix b/pkgs/applications/editors/vscode/extensions/slint.slint/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    stdenv.cc.cc.lib
> +    libxkbcommon
> +    fontconfig
> +    freetype
> +    libinput
> +    libgbm
> +    libgcc
> +  ];

Added a comment https://github.com/slint-ui/slint/issues/2577#issuecomment-3097482018
