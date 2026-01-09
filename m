From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-zsh-plugin: init at 1.0.0-unstable-2025-12-15
Date: Fri, 09 Jan 2026 06:15:42 +0000
Message-ID: <477783.rc2674987280@nixpkgs.nixlore.dev>
In-Reply-To: <477783.rc2674810885@nixpkgs.nixlore.dev>
References: <477783@nixpkgs.nixlore.dev> <477783.rc2674810885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477783#discussion_r2674987280
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-zsh-plugin/package.nix b/pkgs/by-name/fz/fzf-zsh-plugin/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    bash
> +    zsh
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D fzf-settings.zsh $out/share/zsh/fzf-zsh-plugin/fzf-settings.zsh
> +    install -D fzf-zsh-plugin.plugin.zsh $out/share/zsh/fzf-zsh-plugin/fzf-zsh-plugin.plugin.zsh

Following this issue : https://github.com/nix-community/home-manager/issues/6183

There is no predefined path for plugins. Si I tryed to mimic the path that could be expected.
