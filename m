From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cross-seed: core-dump
Date: Sat, 22 Aug 2026 01:46:25 +0000
Message-ID: <553680.c5377181135@nixpkgs.nixlore.dev>
In-Reply-To: <553680@nixpkgs.nixlore.dev>
References: <553680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553680#issuecomment-5377181135
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be affecting many nodejs packages. See e.g. https://github.com/NixOS/nixpkgs/pull/554776. I ran into it on bluesky-pds. @BatteredBunny's fix looks like the right mitigation.
