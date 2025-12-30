From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: recommend using the script from master
Date: Tue, 30 Dec 2025 18:01:30 +0000
Message-ID: <475272.rc2653556919@nixpkgs.nixlore.dev>
In-Reply-To: <475272.patch.bb3cbeeecdc8@nixpkgs.nixlore.dev>
References: <475272@nixpkgs.nixlore.dev> <475272.patch.bb3cbeeecdc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475272#discussion_r2653556919
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -146,12 +146,27 @@ vim-full.customize {
>  
>  Note: this is not possible anymore for Neovim.
>  
> +## The updater script for Vim plugins {#the-updater-script-for-vim-plugins}
> +
> +The updater script itself is separated into two parts:
> +
> +- [`nixpkgs-plugin-update`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix): The library for this updater, and a few others.

do we need to dive into implementation details that might become obsolete ? 
Most users just want to run the updater (and the ones who dont will understand the implementation just fine).
