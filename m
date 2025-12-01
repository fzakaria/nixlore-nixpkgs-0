From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Mon, 01 Dec 2025 20:46:56 +0000
Message-ID: <459520.c3598759633@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3598759633
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using networking.networkmanager? Since in `nixos/modules/services/networking/networkmanager.nix` it's mentioned that it uses nftables unconditionally. Perhaps for waydroid's purposes it's enough, despite it not touching `networking.nftables.enable`
