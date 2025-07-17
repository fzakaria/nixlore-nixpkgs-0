From: "Animus-Surge" <Animus-Surge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/qemu-vm: virtualisation.tpm does not exist
Date: Thu, 17 Jul 2025 20:24:35 +0000
Message-ID: <425910.c3085365186@nixpkgs.nixlore.dev>
In-Reply-To: <425910@nixpkgs.nixlore.dev>
References: <425910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425910#issuecomment-3085365186
X-GitHub-Login: Animus-Surge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you're trying use an emulated tpm on a libvirt VM, is it possible you want [virtualisation.libvirtd.qemu.swtpm.enable](https://search.nixos.org/options?channel=25.05&show=virtualisation.libvirtd.qemu.swtpm.enable&from=0&size=50&sort=relevance&type=packages&query=tpm) instead?

This appears to work, though I had originally tried this but was met with issues, but I suppose this takes into effect after a reboot? Not entirely sure, but this works.

> I know it's confusing, but there are many virt options that won't exist on the host (basically anything in `nixos/modules/virtualisation/qemu-vm.nix`). So you shouldn't use them on the host.

I understand. Is it possible for this to be documented at some point so it is a bit clearer for others?
