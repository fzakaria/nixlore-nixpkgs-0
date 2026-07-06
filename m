From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/vmware-guest.nix: Unable to mount filesystem after flake update
Date: Mon, 06 Jul 2026 17:05:10 +0000
Message-ID: <536590.c4895544334@nixpkgs.nixlore.dev>
In-Reply-To: <536590@nixpkgs.nixlore.dev>
References: <536590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536590#issuecomment-4895544334
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to compare the revisions `jj diff --from e73de5be04e0eff4190a1432b946d469c794e7b4 --to d407951447dcd00442e97087bf374aad70c04cea`, (`e73de5be0` was the one that broke and `d40795144` is the one that fixed) but found nothing that touches `fuse` or `vmhgfs-fuse`, the only way to explain is magic happened here and the only possible answer is Thanks Machine God!

I will be closing this because the issue is fixed.
