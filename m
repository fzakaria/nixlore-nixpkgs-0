From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/qemu-vm: virtualisation.tpm does not exist
Date: Wed, 16 Jul 2025 21:38:31 +0000
Message-ID: <425910.c3081079251@nixpkgs.nixlore.dev>
In-Reply-To: <425910@nixpkgs.nixlore.dev>
References: <425910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425910#issuecomment-3081079251
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you're trying use an emulated tpm on a libvirt VM, is it possible you want [virtualisation.libvirtd.qemu.swtpm.enable](https://search.nixos.org/options?channel=25.05&show=virtualisation.libvirtd.qemu.swtpm.enable&from=0&size=50&sort=relevance&type=packages&query=tpm) instead?
