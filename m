From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/AutoUpgrade: run arbitrary commands
Date: Sun, 03 May 2026 21:55:55 +0000
Message-ID: <516224.c4367270618@nixpkgs.nixlore.dev>
In-Reply-To: <516224@nixpkgs.nixlore.dev>
References: <516224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516224#issuecomment-4367270618
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can already do this now by manipulating the generated systemd unit using the systemd nix options.
Like this for instance: https://git.sr.ht/~r-vdp/nixos-config/tree/85a9902637b73d2dc03cec321fc759e49d294ae0/item/modules/system.nix#L1476

I'm not sure that dedicated module options would really pull their weight here compared to doing this more directly.
