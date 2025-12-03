From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2loopback: Add update script and update to latest version (0.15.3). Fixes Linux 6.18 build.
Date: Wed, 03 Dec 2025 20:32:29 +0000
Message-ID: <467572.c3608728944@nixpkgs.nixlore.dev>
In-Reply-To: <467572@nixpkgs.nixlore.dev>
References: <467572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467572#issuecomment-3608728944
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *DO NOT* know if we can drop the `-${kernel.version}` suffix from `version`. I think it might be possible since it seems the upstream folks seem to try to support all versions at once (based on https://github.com/v4l2loopback/v4l2loopback/commit/3b09d3c53997f5f05e8d0db9222706585dbbe67a)

I'll need a maintainers to verify whether this can be done. If not maybe we can check if `nix-update` supports or could support this extra kernel version suffix.


Maintainers:
- @moni
- @Bot-wxt1221
