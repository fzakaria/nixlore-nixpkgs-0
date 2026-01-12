From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: remove duplicate vscode-diff definition; vimPlugins.codediff-nvim: rename from vscode-diff-nvim
Date: Mon, 12 Jan 2026 22:36:51 +0000
Message-ID: <479502.rc2684136051@nixpkgs.nixlore.dev>
In-Reply-To: <479502.patch.8c95f0d91d8e@nixpkgs.nixlore.dev>
References: <479502@nixpkgs.nixlore.dev> <479502.patch.8c95f0d91d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479502#discussion_r2684136051
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
> @@ -163,6 +163,7 @@ mapAliases (
>      vimproc = vimproc-vim;
>      vimshell = vimshell-vim;
>      vinegar = vim-vinegar;
> +    vscode-diff-nvim = codediff-nvim;

```suggestion
    vscode-diff-nvim = codediff-nvim; # added 2026-01-12
```
