From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init vimPlugins.{duck-nvim,fluoromachine-nvim,nvim-ansible,nvim-dap-ruby}
Date: Sun, 05 Apr 2026 13:57:58 +0000
Message-ID: <506953.rc3036896020@nixpkgs.nixlore.dev>
In-Reply-To: <506953.patch.f8c3bd59211c@nixpkgs.nixlore.dev>
References: <506953@nixpkgs.nixlore.dev> <506953.patch.f8c3bd59211c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506953#discussion_r3036896020
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -371,6 +371,7 @@ https://github.com/dracula/vim/,,dracula-vim
>  https://github.com/Mofiqul/dracula.nvim/,HEAD,
>  https://github.com/stevearc/dressing.nvim/,,
>  https://github.com/Bekaboo/dropbar.nvim/,HEAD,
> +https://github.com/tamton-aquib/duck.nvim,HEAD,

For consistency with the surrounding GitHub entries (and to avoid subtle URL-parsing edge cases in tooling), this repo URL should include a trailing slash, i.e. `https://github.com/tamton-aquib/duck.nvim/` before the comma-separated fields.
```suggestion
https://github.com/tamton-aquib/duck.nvim/,HEAD,
```
