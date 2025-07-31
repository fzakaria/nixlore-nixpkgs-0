From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Re-enable BPF support on powerpc64le
Date: Thu, 31 Jul 2025 11:39:08 +0000
Message-ID: <429053.c3139625035@nixpkgs.nixlore.dev>
In-Reply-To: <429053@nixpkgs.nixlore.dev>
References: <429053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429053#issuecomment-3139625035
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's for powerpc64**le**-linux. So either `-A systemd --argstr crossSystem powerpc64le-linux` or `-A pkgsCross.powernv.systemd`.

(This one should work without applying any other commits, unless something seriously broke about ppc64le cross since I opened this)
