From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fs-watcher-lsp: init at 0.1.0
Date: Fri, 27 Mar 2026 09:35:27 +0000
Message-ID: <503907.rc2999938416@nixpkgs.nixlore.dev>
In-Reply-To: <503907.patch.54d7fa089bb2@nixpkgs.nixlore.dev>
References: <503907@nixpkgs.nixlore.dev> <503907.patch.54d7fa089bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503907#discussion_r2999938416
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fs-watcher-lsp/package.nix b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  passthru = {
> +    tests.version = testers.testVersion { package = fs-watcher-lsp; };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Little file system watcher LSP to reload your editor";
> +    changelog = "htthttps://codeberg.org/Zentropivity/fs_watcher_lsp/releases/tag/v${version}";

```suggestion
    changelog = "https://codeberg.org/Zentropivity/fs_watcher_lsp/releases/tag/v${version}";
```
