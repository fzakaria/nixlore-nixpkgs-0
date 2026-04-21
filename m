From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Tue, 21 Apr 2026 06:38:48 +0000
Message-ID: <511825.rc3115516778@nixpkgs.nixlore.dev>
In-Reply-To: <511825.r4145566912@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev> <511825.r4145566912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#discussion_r3115516778
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-multiplexers/zellij-plugins/README.md b/pkgs/applications/terminal-multiplexers/zellij-plugins/README.md
> @@ -0,0 +1,83 @@
> [...]
> +develop plugins in many different languages. Currently, nixpkgs focuses only on
> +Rust plugins (the majority of them).
> +
> +Most of the plugins were generated using `nix-init` on [awesome-zellij].
> +Excluded plugins from that list (should be packaged later anyway):
> +
> +- [bar-theme-config](https://github.com/allisonhere/zellij-bar-theme-config): not a plugin, but a separate application
> +- [fzf-zellij](https://github.com/k-kuroguro/fzf-zellij): closed source

FWIW: https://github.com/k-kuroguro/fzf-zellij/issues/1 (nothing to do on our side for now).
