From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Thu, 14 May 2026 13:50:10 +0000
Message-ID: <519733.rc3241789370@nixpkgs.nixlore.dev>
In-Reply-To: <519733.patch.59633121bdc7@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev> <519733.patch.59633121bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#discussion_r3241789370
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
> @@ -32,6 +32,8 @@ let
>      extraConfig = ''

maybe use `luarocksConfig` instead of `extraConfig` to leverage a structured config. The comments wont appear anymore in the generated config but will remain in the nix code
