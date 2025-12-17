From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.xorgserver: need to keep 21.1.18 due to upstream regression
Date: Wed, 17 Dec 2025 10:44:13 +0000
Message-ID: <471620.c3664761446@nixpkgs.nixlore.dev>
In-Reply-To: <471620@nixpkgs.nixlore.dev>
References: <471620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471620#issuecomment-3664761446
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before this is fixed in the upstream, we need to keep the 21.1.18 version available in nixpkgs for affected users.

Given the upgrade included security fixes downgrading does not seem like the right play here.

The issue appears to have been fixed upstream: https://gitlab.freedesktop.org/xorg/xserver/-/issues/1848

21.1.21 has been released with the fixes (reverts in this case): https://lists.x.org/archives/xorg-announce/2025-November/003643.html
We should bump to this version instead.
