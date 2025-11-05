From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.tests: fix
Date: Wed, 05 Nov 2025 14:49:39 +0000
Message-ID: <458803.rc2494879082@nixpkgs.nixlore.dev>
In-Reply-To: <458803.patch.afa668c7550a@nixpkgs.nixlore.dev>
References: <458803@nixpkgs.nixlore.dev> <458803.patch.afa668c7550a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458803#discussion_r2494879082
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -113,19 +113,19 @@ in
>            pluginsToCheck =
>              map (grammar: grammarToPlugin grammar)
>                # true is here because there is `recurseForDerivations = true`

```suggestion
              # non-derivations are here because there is a `recurseForDerivations = true`
```
