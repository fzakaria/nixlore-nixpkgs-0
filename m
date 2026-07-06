From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/vmware-guest.nix: Unable to mount filesystem after flake update
Date: Mon, 06 Jul 2026 09:26:29 +0000
Message-ID: <536590.c4891188670@nixpkgs.nixlore.dev>
In-Reply-To: <536590@nixpkgs.nixlore.dev>
References: <536590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536590#issuecomment-4891188670
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what changed, I just decided to try again after @jshholland comment and setting `programs.fuse.enable = true;` did the trick and I am able to mount the disk now.
