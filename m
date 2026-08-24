From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Mon, 24 Aug 2026 20:18:49 +0000
Message-ID: <501336.c5400826576@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-5400826576
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> im facing the exact same issue removing `/var/lib/libvirt/secrets/secrets-encryption-key` and restarting libvirtd does work but it has to be done on every reboot
> 
> also, persisting `/etc/machine-id` did not help i'm using nix-preservation and followed this to persist that file: https://github.com/nix-community/preservation/blob/main/TODO.md?plain=1#L4

You also need to persiste ´/var/lib/systemd´ and ´/var/lib/libvirt´
