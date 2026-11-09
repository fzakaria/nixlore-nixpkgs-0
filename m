From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_xanmod_latest.kernel
Date: Mon, 09 Nov 2026 20:20:23 +0000
Message-ID: <585672.c6750466803@nixpkgs.nixlore.dev>
In-Reply-To: <585672@nixpkgs.nixlore.dev>
References: <585672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585672#issuecomment-6750466803
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless I'm mistaken, I believe this was fixed in [#584576](https://github.com/NixOS/nixpkgs/pull/584576). Could you please try building with the latest master?

Yep you're right! I just spotted that as well:

https://github.com/NixOS/nixpkgs/blob/d06fc1aa6304f6a4e4b643d1d4f1a23db210bb0b/pkgs/top-level/linux-kernels.nix#L136-L142

Looks like unstable needs to catch up in that respect. Suppose I'll hobble together an override until it lands, thanks!
