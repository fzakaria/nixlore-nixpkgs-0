From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Fri, 12 Sep 2025 16:06:35 +0000
Message-ID: <438765.c3285868329@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3285868329
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does work and must work. You're evidently still on a broken kernel.

In step 2, "current kernel" means a kernel without the bug. If you need help figuring out how to update your system, please ask on Discourse or something rather than further inflating the thread (and keep in mind I'm on unstable using 6.16.6, other channels and kernel versions will differ).
