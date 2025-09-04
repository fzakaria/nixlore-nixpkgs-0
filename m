From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Thu, 04 Sep 2025 06:38:18 +0000
Message-ID: <439700.c3252144758@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3252144758
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the grub-related changes in #403746 can point to the new option. Does that sound good?
> 
> LGTM, should i split the grub part from #403746 to a seperate pr which does not involve changes in linux kernel. This seperate pr will not include nixosTest.device-tree.{systemd-boot,grub} as it require specifying deviceTree {blob, source} directly in deviceTree module.

I think that would be best.

@ElvishJerricco any thoughts on this PR versus #396334? It seems like we have a good way forward with this one.
