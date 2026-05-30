From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.reactive-nvim: init at unstable-2026-05-30
Date: Sat, 30 May 2026 17:36:47 +0000
Message-ID: <526045.rc3329078486@nixpkgs.nixlore.dev>
In-Reply-To: <526045.r4395699614@nixpkgs.nixlore.dev>
References: <526045@nixpkgs.nixlore.dev> <526045.r4395699614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526045#discussion_r3329078486
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/reactive-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/reactive-nvim/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    hash = "sha256-F2H1hH4MxNUFMKDtkrTbF8PwZW6SzXsbQidVWX/2N+M=";
> +  };
> +
> +  meta = {
> +    description = "Neovim plugin for applying highlights dynamically based on modes and window states";
> +    homepage = "https://github.com/rasulomaroff/reactive.nvim";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

Consider maintaining the package, otherwise it may be removed at some point, because nobody cares about it.
