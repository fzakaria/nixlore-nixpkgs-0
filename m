From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.difftastic-nvim: init at 0.0.9
Date: Mon, 01 Jun 2026 09:23:35 +0000
Message-ID: <526605.rc3333025581@nixpkgs.nixlore.dev>
In-Reply-To: <526605.patch.2fb8f5e5a4c3@nixpkgs.nixlore.dev>
References: <526605@nixpkgs.nixlore.dev> <526605.patch.2fb8f5e5a4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526605#discussion_r3333025581
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    # needed for the update script
> +    inherit difftastic-nvim-lib;
> +
> +  };
> +
> +  meta = {
> +    description = "A Neovim plugin that displays difftastic's structural diffs in a side-by-side view with syntax highlighting. ";

```suggestion
    description = "Displays difftastic's structural diffs in a side-by-side view with syntax highlighting";
```

- The fact that it's in the `vimPlugins` set implies that it's a Neovim plugin.
- Remove period.
