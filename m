From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 08 Apr 2026 22:45:04 +0000
Message-ID: <498887.c4210180674@nixpkgs.nixlore.dev>
In-Reply-To: <498887@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#issuecomment-4210180674
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note the last commit 0609f1b that tries to fix the Atuin configuration file discovery, which seems to be designed for user-space only.

> Fix this by setting `ATUIN_CONFIG_DIR=/etc/atuin` and placing config files at `/etc/atuin/` instead of `/etc/xdg/atuin/`. Users who want per-user configuration can override `ATUIN_CONFIG_DIR` in their shell profile.
