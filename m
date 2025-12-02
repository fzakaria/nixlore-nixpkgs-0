From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Tue, 02 Dec 2025 10:35:06 +0000
Message-ID: <459520.c3601350531@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3601350531
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out to be an upstream issue that waydroid requires the 53 port. 🤦 

https://github.com/waydroid/waydroid/issues/117
https://github.com/waydroid/waydroid/issues/903
https://github.com/waydroid/waydroid/issues/1705
