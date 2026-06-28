From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv-nvim: init at 0-unstable-2026-06-28
Date: Sun, 28 Jun 2026 22:20:50 +0000
Message-ID: <536452.r4588174575@nixpkgs.nixlore.dev>
In-Reply-To: <536452@nixpkgs.nixlore.dev>
References: <536452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536452#pullrequestreview-4588174575
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution.
Two things need to be fixed however:
- commit and PR name should be `vimPlugins.direnv-nvim: ...`
- You should have used the update script to add the plugin, which adds an entry to `vim-plugin-names`. See https://nixos.org/manual/nixpkgs/unstable/#adding-new-plugins-to-nixpkgs
