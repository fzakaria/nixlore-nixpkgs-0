From: "mettavi" <mettavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/refind: Broken with boot.loader.efi.canTouchEfiVariables = false
Date: Mon, 20 Oct 2025 09:51:58 +0000
Message-ID: <452075.c3421315656@nixpkgs.nixlore.dev>
In-Reply-To: <452075@nixpkgs.nixlore.dev>
References: <452075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452075#issuecomment-3421315656
X-GitHub-Login: mettavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same problem. There are no nixos generations in the refind menu.

I am running NixOS on a T2 mac, which doesn't like anything to touch the NVRAM, so I have disabled `canTouchEfiVariables` as above.

If I copy `refind.conf` into the `/boot/efi/BOOT` directory, the generations show up, but subsequent generations or other configuration edits don't show up there, but at `/boot/efi/refind/refind.conf`
