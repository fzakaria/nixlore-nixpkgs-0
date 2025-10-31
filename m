From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: Can't copy on wayland (GNOME)
Date: Fri, 31 Oct 2025 13:22:50 +0000
Message-ID: <439041.c3473075276@nixpkgs.nixlore.dev>
In-Reply-To: <439041@nixpkgs.nixlore.dev>
References: <439041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439041#issuecomment-3473075276
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and `programs.neovim.finalPackage` is read-only

Use `programs.neovim.package`, `finalPackage` is an internal thing

```nix
programs.neovim.package = pkgs.neovim.override { waylandSupport = false; };
```
