From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add upstream units for boot counting
Date: Mon, 25 Aug 2025 21:39:57 +0000
Message-ID: <436893.c3221828231@nixpkgs.nixlore.dev>
In-Reply-To: <436893@nixpkgs.nixlore.dev>
References: <436893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436893#issuecomment-3221828231
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can just use additionalUpstreamUnits

I don't know how I missed that option, even though I looked at the source in nixpkgs. Thanks for pointing that out!
But I still think that it makes sense to just include them by default, to make the boot-counting feature supported in case the bootloader supports it.
