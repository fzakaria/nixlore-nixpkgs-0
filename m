From: "random-user28" <random-user28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 15:24:57 +0000
Message-ID: <575192.c6319664136@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6319664136
X-GitHub-Login: random-user28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this on NixOS unstable, with nixpkgs revision '02c087f3fe673c9e317f206a627cb6b910336dbe' and Linux kernel '6.18.57'.

The VirtualBox build fails because 'vboxdrv.ko.cer', 'vboxnetflt.ko.cer', and 'vboxnetadp.ko.cer' are missing.
