From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.availableKernelModules: add "xhci-pci-prom21" from version 7.2
Date: Fri, 17 Jul 2026 16:11:30 +0000
Message-ID: <540456.c5005179034@nixpkgs.nixlore.dev>
In-Reply-To: <540456@nixpkgs.nixlore.dev>
References: <540456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540456#issuecomment-5005179034
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I have taken a look at `nixos-generate-config` and it actually nicely adds `xhci_pci_prom21` to the list of needed modules. However, how do we make sure the update from 7.1 to 7.2 is smooth for everyone?
