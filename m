From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 15 Dec 2025 03:02:59 +0000
Message-ID: <470883.rc2617801784@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2617801784
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -100,7 +117,7 @@ in
>              ln -s ${withAllGrammars}/CONTRIBUTING.md .
>              export ALLOWED_INSTALLATION_FAILURES=ipkg,norg,verilog

```suggestion
```

This was the part I was thinking about. We were skipping certain failures because the nvim version running the test expected them ( they were removed from main)
