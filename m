From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.tuxedo-drivers: 4.14.0 -> 4.15.4
Date: Wed, 10 Sep 2025 05:50:35 +0000
Message-ID: <441147.c3273410817@nixpkgs.nixlore.dev>
In-Reply-To: <441147@nixpkgs.nixlore.dev>
References: <441147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441147#issuecomment-3273410817
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By convention, the commit messages should all start with `tuxedo-drivers:`.
Also in this case it's probably better to squash the commits (combine them to a single change), since it will not build without the patch at all.
On the other hand the `udev` related change can and should probably be in it's own commit.

if you need help with how to do that with git, do give a shout!
