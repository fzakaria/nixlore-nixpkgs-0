From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-nvim: add plenary-nvim dependency
Date: Sat, 21 Feb 2026 12:32:30 +0000
Message-ID: <492746.c3938713289@nixpkgs.nixlore.dev>
In-Reply-To: <492746@nixpkgs.nixlore.dev>
References: <492746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492746#issuecomment-3938713289
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR :pray: 

`telescope-nvim` is defined in the `luaPackages` package set. It already has `plenary-nvim` as a dependency.

https://github.com/NixOS/nixpkgs/blob/f4f54061a12ebbdd03d7c53eed54d1e135840624/pkgs/development/lua-modules/generated-packages.nix?plain=1#L5009

The override added by this PR is redundant.
