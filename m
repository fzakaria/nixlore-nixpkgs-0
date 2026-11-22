From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] linuxPackages.nvidiaPackages.production: 595.71.05 -> 595.112.07
Date: Sun, 22 Nov 2026 16:55:39 +0000
Message-ID: <591719.c7082446258@nixpkgs.nixlore.dev>
In-Reply-To: <591719@nixpkgs.nixlore.dev>
References: <591719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591719#issuecomment-7082446258
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should have a better strategy than freezing packages because we're scared of breaking changes

As far as I understood @kiskae in the past about this issue, this can be fixed _if_ we find a way to do late activation for the userland driver version changes, i.e., only after a reboot. Otherwise the kernel driver version will be incompatible with the userland driver version until reboot.
