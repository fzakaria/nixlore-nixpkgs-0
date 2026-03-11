From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.devexcuses-nvim: init at 2026-03-11
Date: Wed, 11 Mar 2026 19:55:47 +0000
Message-ID: <499011.c4041815322@nixpkgs.nixlore.dev>
In-Reply-To: <499011@nixpkgs.nixlore.dev>
References: <499011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499011#issuecomment-4041815322
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "mahyarmirrashed/devexcuses.nvim"'` is not working. I keep getting 429s. I tried setting the `--github-token` but the script would crash when I add it.
