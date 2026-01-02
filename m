From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 02 Jan 2026 22:00:46 +0000
Message-ID: <446307.c3706295440@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3706295440
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's all working good as far as I'm concerned.

To ease the migration of other users, you might consider triggering helpful error messages on legacy configs by implementing the appropriate calls to `mkRenamedOptionModule` / `mkRemovedOptionModule` (the latter seems to be all centralized in `nixos/modules/rename.nix`).
