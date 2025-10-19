From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fff-nvim: init at 0-unstable-2025-10-18
Date: Sun, 19 Oct 2025 14:03:45 +0000
Message-ID: <453501.rc2443328699@nixpkgs.nixlore.dev>
In-Reply-To: <453501.patch.07c4866d6d24@nixpkgs.nixlore.dev>
References: <453501@nixpkgs.nixlore.dev> <453501.patch.07c4866d6d24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453501#discussion_r2443328699
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  openssl,
> +  pkg-config,
> +  rustPlatform,
> +  vimUtils,
> +  pkgs,

question: Has this convention changed?


```suggestion
  perl,
```
