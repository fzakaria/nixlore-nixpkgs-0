From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Mon, 01 Dec 2025 20:58:00 +0000
Message-ID: <459520.c3598800393@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3598800393
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what is going on here, I cannot replicate needing to set `networking.nftables.enable = true;`
As for `dnsmasq` failing, this is likely due to a conflict with the nameserver you're running locally. You can try using your ISP's dns server temporarily to confirm this.
