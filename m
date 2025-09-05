From: "timholl" <timholl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lxd: fails to start VMs
Date: Fri, 05 Sep 2025 17:46:54 +0000
Message-ID: <440382.c3259259581@nixpkgs.nixlore.dev>
In-Reply-To: <440382@nixpkgs.nixlore.dev>
References: <440382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440382#issuecomment-3259259581
X-GitHub-Login: timholl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Incus project strives for multi distro support, so frequently merges patches for things like new qemu fixes even for LTS.

Thank you for pointing me to Incus, it somehow managed to fly totally off my radar! 😃 It looks very promising.

Had I known there exists an improved fork of LXD that is freed from Canonical, maintained by the original LXC people and is also already packaged for NixOS, I would have picked Incus every day of the year.

> This may be a good time to actually remove it completely and guide users to Incus.

Agreed. Maybe the [LXD on NixOS wiki page](https://nixos.wiki/wiki/LXD) could be a good start to point users to Incus (if it is not removed when LXD is removed from NixOS).
