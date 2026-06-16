From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-initrd: skip activation when init= is not a NixOS system
Date: Tue, 16 Jun 2026 15:02:06 +0000
Message-ID: <532008.c4720212572@nixpkgs.nixlore.dev>
In-Reply-To: <532008@nixpkgs.nixlore.dev>
References: <532008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532008#issuecomment-4720212572
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you extend the test to test both the nixos-init and the current approach?
> 
> I extended the tests and found out that some logic in nixos-init and etc-overlay needed to be changed.

I also noticed, it's probably a simple fix. I'll look into it but probably not today.
