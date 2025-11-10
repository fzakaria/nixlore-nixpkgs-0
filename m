From: "HarryPeach" <HarryPeach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: docker-in-docker fails on Linux Kernel (6.17)
Date: Mon, 10 Nov 2025 14:34:02 +0000
Message-ID: <451967.c3512060867@nixpkgs.nixlore.dev>
In-Reply-To: <451967@nixpkgs.nixlore.dev>
References: <451967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451967#issuecomment-3512060867
X-GitHub-Login: HarryPeach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very possibly fixed for **waydroid specifically** here: https://github.com/waydroid/waydroid/issues/2094

For other purposes, this is still broken. Hoping that this can potentially be resolved by https://docs.docker.com/engine/network/firewall-nftables/ in the future (Docker Engine 29 is not yet ported to NixOS). Currently having to pin my kernel to 6.16 for now (but also means I can't update my other packages anymore since this version is deprecated and refuses to rebuild 🥴)
