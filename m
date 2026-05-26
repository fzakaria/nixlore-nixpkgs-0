From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: allow extra table content with nftables
Date: Tue, 26 May 2026 16:20:40 +0000
Message-ID: <524405.c4546123889@nixpkgs.nixlore.dev>
In-Reply-To: <524405@nixpkgs.nixlore.dev>
References: <524405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524405#issuecomment-4546123889
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per [your message in NixOS Networking](https://matrix.to/#/!tCyGickeVqkHsYjWnh:nixos.org/$QVSWc1gV6MwO8KjtKRgdGa85nKahm4un9jY6w9Z1I70?via=nixos.org&via=matrix.org&via=kanp.ai);
> hexa: huh, in nixos/infra we use
> > tables."nixos-fw".content = lib.mkBefore ''

perhaps this should just be added as a "tip" to the wiki or a relevant documentation section?
