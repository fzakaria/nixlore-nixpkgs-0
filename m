From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.direnv-nvim: init at 2025-08-26
Date: Mon, 22 Sep 2025 20:46:48 +0000
Message-ID: <443817.c3321437860@nixpkgs.nixlore.dev>
In-Reply-To: <443817@nixpkgs.nixlore.dev>
References: <443817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443817#issuecomment-3321437860
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can always rename those plugins, just like we do in aliases.nix.

Not _cleanly_ reversible. Deciding now for which plugin to map to `vimPlugins.direnv-nvim` is slightly risky as changing the upstream repo might break user's workflow (you cannot really use `aliases.nix` for this).
On the other hand, prefixing each variant by the author's name does not provide good ergonomics.
As the PR author was willing to contact the plugin devs, I said that it was a fairly good idea.
