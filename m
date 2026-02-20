From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-02-19
Date: Fri, 20 Feb 2026 06:51:17 +0000
Message-ID: <492378.c3932028964@nixpkgs.nixlore.dev>
In-Reply-To: <492378@nixpkgs.nixlore.dev>
References: <492378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492378#issuecomment-3932028964
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`TCP_CONG_CUBIC`](https://cateee.net/lkddb/web-lkddb/TCP_CONG_CUBIC.html) was changed to `m` in xanmod `6.18.13` (although [the default](https://github.com/torvalds/linux/blob/05f7e89ab9731565d8a62e3b5d1ec206485eeb0b/net/ipv4/Kconfig#L498) is still `y` in the normal kernel). I don't know why this change was made and the implication behind it, but should we also do the same?
