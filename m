From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 25 Jan 2026 20:34:33 +0000
Message-ID: <446307.c3797203362@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3797203362
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mine lives [here](https://gitlab.com/gaj-nixos/shared/-/blob/dd27b0968a1866cdb206e5d3dbf5d271b8e3b9de/features/webApps/crowdsec/modules.nix)

I've made my own 'framework' that injects cfg, settings and enable in the module inputs, so you'll need to adapt it a little.
