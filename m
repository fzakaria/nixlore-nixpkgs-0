From: "Arcohol" <Arcohol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Mon, 24 Nov 2025 20:35:45 +0000
Message-ID: <459520.c3572627629@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3572627629
X-GitHub-Login: Arcohol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems NixOS (`nixos-unstable`) uses iptables with the nftables backend by default. Would it make sense to use `waydroid-nftables` by default instead?
