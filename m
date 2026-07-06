From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] neovim-unwrapped: 0.12.3 -> 0.12.4
Date: Mon, 06 Jul 2026 19:51:04 +0000
Message-ID: <539017.c4897001134@nixpkgs.nixlore.dev>
In-Reply-To: <539017@nixpkgs.nixlore.dev>
References: <539017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539017#issuecomment-4897001134
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix why-depends /nix/store/9p13p7r7mj2d781xhmaivwbm15kjp71b-vimacs-182.drv /nix/store/l3m9xkq5p546gqlw451q5y7dmqc84w78-neovim-unwrapped-0.12.4.drv
/nix/store/9p13p7r7mj2d781xhmaivwbm15kjp71b-vimacs-182.drv
└───/nix/store/9v78bsr1h04yamz4y4kiz34gxl2k778y-vimplugin-vimacs-0.96-unstable-2016-03-24.drv
    └───/nix/store/22hv1h6lw75zpsl6gjvv4q64apy6wpk9-vim-command-check-hook.drv
        └───/nix/store/l3m9xkq5p546gqlw451q5y7dmqc84w78-neovim-unwrapped-0.12.4.drv
```
