From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] miniupnpd: 2.3.9 -> 2.3.10
Date: Sun, 02 Aug 2026 19:35:45 +0000
Message-ID: <548507.r4839550243@nixpkgs.nixlore.dev>
In-Reply-To: <548507@nixpkgs.nixlore.dev>
References: <548507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548507#pullrequestreview-4839550243
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test failures do not seem to be new.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548507 --additional-package miniupnpd.tests`
Commit: `d2cdd0b3b9e182bbe1829e3b404d396a98ee8413`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- miniupnpd.tests.bittorrent-integration
- miniupnpd.tests.upnp.iptables
- miniupnpd.tests.upnp.nftables

  :white_check_mark: 2 packages built:

- miniupnpd
- miniupnpd-nftables

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
