From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] miniupnpd: require nftables, drop iptables support
Date: Fri, 25 Sep 2026 22:01:14 +0000
Message-ID: <566944.c5840264083@nixpkgs.nixlore.dev>
In-Reply-To: <566944@nixpkgs.nixlore.dev>
References: <566944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566944#issuecomment-5840264083
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566944 --tests`
Commit: `ba2fd5b4bc2cbc71d1cc02ccf3abcd37e5e68e7c`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests

  :fast_forward: 3 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- miniupnpd.tests.bittorrent-integration (miniupnpd-nftables.tests.bittorrent-integration)
- miniupnpd.tests.upnp (miniupnpd-nftables.tests.upnp)

  :white_check_mark: 1 package built:

- miniupnpd (miniupnpd-nftables)

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests

  :fast_forward: 3 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- miniupnpd.tests.bittorrent-integration (miniupnpd-nftables.tests.bittorrent-integration)
- miniupnpd.tests.upnp (miniupnpd-nftables.tests.upnp)

  :white_check_mark: 1 package built:

- miniupnpd (miniupnpd-nftables)
