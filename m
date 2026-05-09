From: "th3voic3" <th3voic3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Sat, 09 May 2026 20:02:58 +0000
Message-ID: <501336.c4413554497@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4413554497
X-GitHub-Login: th3voic3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, just tested again. So far I am pinning libvirt and qemu to stable to work around this. With the upcoming release of 26.05 I am assuming that  this will stop working though.

I am using impermanence but I'm persisting the libvirt folder and if I have the unstable package active I have to remove /var/lib/libvirt/secrets/secrets-encryption-key after every reboot.
