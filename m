From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VMs with UEFI and systemd-boot fail to boot (storage not found)
Date: Wed, 13 May 2026 06:10:52 +0000
Message-ID: <519653.c4437891771@nixpkgs.nixlore.dev>
In-Reply-To: <519653@nixpkgs.nixlore.dev>
References: <519653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519653#issuecomment-4437891771
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. Turns out you need `boot.loader.efi.canTouchEfiVariables`, and to make sure to delete any existing `.fd` files when adding it.
