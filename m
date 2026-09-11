From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/initrd.systemd: hangs boot of Proxmox guest VMs (randomly)
Date: Fri, 11 Sep 2026 13:47:26 +0000
Message-ID: <539277.c5635363178@nixpkgs.nixlore.dev>
In-Reply-To: <539277@nixpkgs.nixlore.dev>
References: <539277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539277#issuecomment-5635363178
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to solve this problem by importing `(modulesPath + "/virtualisation/proxmox-image.nix")`, even though the VM was created from the install ISO.
