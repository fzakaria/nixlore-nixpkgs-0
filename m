From: "MartenBE" <MartenBE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_19.virtualbox: fix build
Date: Tue, 21 Apr 2026 16:14:35 +0000
Message-ID: <497995.c4290089498@nixpkgs.nixlore.dev>
In-Reply-To: <497995@nixpkgs.nixlore.dev>
References: <497995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497995#issuecomment-4290089498
X-GitHub-Login: MartenBE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the PR. As far as I can remember, VirtualBox 7.2.6 just had initial support for linux 6.19 and the VirtualBox Guest Additions. Not for the host part. Hence, this PR would add a new "feature". Instead of merging this PR, I would prefer to just wait for the next VirtualBox release.

VirtualBox 7.2.8 is out which should address this issue:

https://github.com/VirtualBox/virtualbox/issues/467#issuecomment-4289400927
