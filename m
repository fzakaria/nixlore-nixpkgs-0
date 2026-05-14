From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virtiofsd missing as dependency
Date: Thu, 14 May 2026 17:29:14 +0000
Message-ID: <517409.c4453100173@nixpkgs.nixlore.dev>
In-Reply-To: <517409@nixpkgs.nixlore.dev>
References: <517409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517409#issuecomment-4453100173
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been a while since I looked at my libvirt setup so this might be completely incorrect, but you mentioned
> And even when it is installed manually it isn't usable

How did you install virtiofsd?
In my config, it's set as
```nix
{
  virtualisation.libvirtd.qemu.vhostUserPackages = [ pkgs.virtiofsd ];
}
```
[which is also explicitely mentioned as an example of this option](https://search.nixos.org/options?channel=25.11&query=virtualisation.libvirtd.qemu.vhostUserPackages#show=option%253Avirtualisation.libvirtd.qemu.vhostUserPackages), and as far as I remember things did seem to work fine this way.
