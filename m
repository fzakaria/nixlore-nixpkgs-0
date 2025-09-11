From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Thu, 11 Sep 2025 04:59:44 +0000
Message-ID: <438765.c3277598982@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3277598982
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good news: looks like the kernel fix is in 6.16.6 and 6.12.46 (and possibly older kernels, didn't check them), so [#441680](https://github.com/NixOS/nixpkgs/pull/441680) should fix this once and for all.

I wouldn't call this "once and for all". It does fix this regression and while regressions are not supposed to happen, as a user of NixOS I would prefer a plan of action for the next time a package gets broken by an update in a singleton package so that this can get fixed semi-automatically.
