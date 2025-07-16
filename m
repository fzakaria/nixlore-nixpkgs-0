From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/qemu-vm: virtualisation.tpm does not exist
Date: Wed, 16 Jul 2025 22:49:42 +0000
Message-ID: <425910.c3081607835@nixpkgs.nixlore.dev>
In-Reply-To: <425910@nixpkgs.nixlore.dev>
References: <425910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425910#issuecomment-3081607835
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know it's confusing, but there are many virt options that won't exist on the host (basically anything in `nixos/modules/virtualisation/qemu-vm.nix`). So you shouldn't use them on the host.
