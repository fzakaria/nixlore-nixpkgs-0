From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/boot: system no longer boots with systemd stage 1
Date: Wed, 03 Jun 2026 10:54:33 +0000
Message-ID: <527478.c4611587828@nixpkgs.nixlore.dev>
In-Reply-To: <527478@nixpkgs.nixlore.dev>
References: <527478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527478#issuecomment-4611587828
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I will have to put a filesystem on `/dev/mapper/cryptkey` and put `/keyfile` in there, where will this filesystem be mounted? Because I also have to change the `keylocation` on my ZFS datasets.

Are there any other good solutions for this setup with systemd stage 1, that would maybe avoid the `cryptkey` partition altogether?

I feel like more people will be hit by this, because using a plain `/dev/mapper/cryptkey` to unlock a series of LUKS devices and ZFS pools, seems to be fairly popular, judging from the many blog posts written on this, e.g.  
https://ipetkov.dev/blog/installing-nixos-and-zfs-on-my-desktop/  
https://blog.xaviermaso.com/2019/02/28/NixOS-on-a-Dell-XPS15-9560.html  
https://grahamc.com/blog/nixos-on-dell-9560/  
https://ipetkov.dev/blog/nixos-on-the-pibox/
