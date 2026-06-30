From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.{neovim-project,neovim-session-manager}: init
Date: Tue, 30 Jun 2026 14:16:22 +0000
Message-ID: <536100.r4601152302@nixpkgs.nixlore.dev>
In-Reply-To: <536100@nixpkgs.nixlore.dev>
References: <536100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536100#pullrequestreview-4601152302
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> The problem seems that the session manager itself relies on [neovim-session-manager](https://github.com/Shatur/neovim-session-manager?rgh-link-date=2026-06-30T14%3A10%3A56Z)!

Yep, according to the README, neovim-session-manager and plenary-nvim are dependencies. They need to be added in [`overrides.nix`](https://github.com/nixos/nixpkgs/blob/91f5306c86fa90feae5cd203927ad5e21572a859/pkgs/applications/editors/vim/plugins/overrides.nix).
