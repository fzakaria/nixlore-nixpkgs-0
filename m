From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Apply patch to fix endianess detection
Date: Sat, 30 Aug 2025 00:36:17 +0000
Message-ID: <437668.c3238766448@nixpkgs.nixlore.dev>
In-Reply-To: <437668@nixpkgs.nixlore.dev>
References: <437668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437668#issuecomment-3238766448
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has the patch been submitted upstream?
> 
> (I don't mean to block on that, because probably OpenWrt will keep it up to date, but would still be nice to make sure upstream has been informed.)

Seemingly not, here's the openwrt PR https://github.com/openwrt/packages/pull/11242

Pushed the CONFIG_BIG_ENDIAN env var that I was missing (default is littleEndian so that's why it worked without setting it)
and tested that the var works by switching around the n and y
