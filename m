From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowdsec-firewall-bouncer: use cscli from the nix store instead of /run/current-system/sw/bin
Date: Sat, 03 Jan 2026 15:35:56 +0000
Message-ID: <476312.r3624373122@nixpkgs.nixlore.dev>
In-Reply-To: <476312@nixpkgs.nixlore.dev>
References: <476312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476312#pullrequestreview-3624373122
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I referenced the `cscli` in `/run/current-system/sw/bin` to use the wrapper that the `crowdsec` module creates ([see here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/crowdsec.nix#L511)).
But in our case, we need nothing that the wrapper does, so directly using the package's `cscli` seems indeed better 👍

Reviewed-by: nicomem <nicomem@users.noreply.github.com>
