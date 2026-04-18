From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: Allow three value variant in ipv6AcceptRAConfig.RouteMetric option
Date: Sat, 18 Apr 2026 14:31:19 +0000
Message-ID: <507540.c4273902290@nixpkgs.nixlore.dev>
In-Reply-To: <507540@nixpkgs.nixlore.dev>
References: <507540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507540#issuecomment-4273902290
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507540 --additional-package nixosTests.systemd-networkd-vrf --additional-package nixosTests.systemd-networkd-dhcp-server-static-leases --additional-package nixosTests.systemd-networkd-ipv6-prefix-delegation --additional-package nixosTests.systemd-networkd --additional-package nixosTests.systemd-networkd-dhcpserver --additional-package nixosTests.systemd-networkd-batadv --additional-package nixosTests.systemd-networkd-bridge`
Commit: `18d69f6e9d0a7ebdc9a5a018b80e5066358fbc23`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nixosTests.systemd-networkd-dhcp-server-static-leases

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 tests built:

- nixosTests.systemd-networkd
- nixosTests.systemd-networkd-batadv
- nixosTests.systemd-networkd-bridge
- nixosTests.systemd-networkd-dhcpserver
- nixosTests.systemd-networkd-ipv6-prefix-delegation
- nixosTests.systemd-networkd-vrf
