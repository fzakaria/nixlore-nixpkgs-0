From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Tue, 09 Sep 2025 21:33:37 +0000
Message-ID: <438765.c3272347376@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3272347376
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads-up for anyone who, like me, never had to build a kernel before. If you apply the [kernel patch](https://github.com/tailscale/tailscale/issues/16966#issuecomment-3246030218), you will need a lot of space in `/tmp` to build the kernel. For me it was about 27 GB. [Apparently that's normal](https://discourse.nixos.org/t/kernel-build-uses-more-than-16-gb-of-space/69107).
