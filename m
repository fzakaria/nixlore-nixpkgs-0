From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins = {tmux-sm, t-smart-tmux-session-manager}: init at 0-unstable-2026-05-14
Date: Tue, 19 May 2026 11:43:51 +0000
Message-ID: <520073.rc3265978733@nixpkgs.nixlore.dev>
In-Reply-To: <520073.patch.c08873b7bd31@nixpkgs.nixlore.dev>
References: <520073@nixpkgs.nixlore.dev> <520073.patch.c08873b7bd31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520073#discussion_r3265978733
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -1056,6 +1056,49 @@ in
> [...]
> +            findutils
> +            coreutils
> +          ]
> +        }
> +    '';
> +    meta = {
> +      homepage = "https://github.com/vimlinuz/tmux-sm";
> +      description = "A fuzzy terminal popup to manage tmux sessions using `fzf`.";

`meta.description` violates nixpkgs guidelines: it starts with an indefinite article and ends with punctuation. Please rephrase so it does not start with "A/The" and does not end with a period (see pkgs/README.md meta.description rules).
