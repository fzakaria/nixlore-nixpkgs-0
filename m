From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_19.virtualbox: fix build
Date: Mon, 09 Mar 2026 15:59:56 +0000
Message-ID: <497995.c4024837621@nixpkgs.nixlore.dev>
In-Reply-To: <497995@nixpkgs.nixlore.dev>
References: <497995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497995#issuecomment-4024837621
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the PR. As far as I can remember, VirtualBox 7.2.6 just had initial support for linux 6.19 and the VirtualBox Guest Additions. Not for the host part. Hence, this PR would add a new "feature". Instead of merging this PR, I would prefer to just wait for the next VirtualBox release.

I understand your argument. ~~My counterargument would be "is it even initial support for kernel 6.19 if it doesn't even compile for kernel 6.19?".~~ If you still prefer to wait for the next VirtualBox release, I'll close this PR.

EDIT: I just looked at the release notes and you're right, they only claim initial kernel 6.19 support for the Guest Additions. I'll close the PR now.
