From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethersync: 0.8.0 -> teamtype: 0.9.0; update editor plugins
Date: Fri, 31 Oct 2025 11:26:02 +0000
Message-ID: <456770.rc2481106979@nixpkgs.nixlore.dev>
In-Reply-To: <456770.patch.c9a798a92686@nixpkgs.nixlore.dev>
References: <456770@nixpkgs.nixlore.dev> <456770.patch.c9a798a92686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456770#discussion_r2481106979
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

Not sure how this is usually done for `vscode-extensions`, but we should probably add an alias for `vimPlugins.ethersync` in `pkgs/applications/editors/vim/plugins/aliases.nix`, as well.
