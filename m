From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/firewalld: convert bool settings to yes/no
Date: Fri, 27 Mar 2026 04:35:32 +0000
Message-ID: <503248.c4140115632@nixpkgs.nixlore.dev>
In-Reply-To: <503248@nixpkgs.nixlore.dev>
References: <503248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503248#issuecomment-4140115632
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503248 -p firewalld -p firewalld-gui -p nixosTests.firewalld -p nixosTests.firewall-firewalld -p nixosTests.firewall -p nixosTests.firewall-nftables`
Commit: [`da6e57e100d1a1aaade10e39e467136b22eb36ba`](https://github.com/NixOS/nixpkgs/commit/da6e57e100d1a1aaade10e39e467136b22eb36ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da6e57e100d1a1aaade10e39e467136b22eb36ba..pull/503248/head))
Merge: [`9aa7436b3b8b3ad4211127aedab9ccc542711237`](https://github.com/NixOS/nixpkgs/commit/9aa7436b3b8b3ad4211127aedab9ccc542711237)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23631156180

---
### `x86_64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.firewall
- nixosTests.firewall-firewalld
- nixosTests.firewall-nftables
- nixosTests.firewalld

  :white_check_mark: 2 packages built:

- firewalld
- firewalld-gui

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- nixosTests.firewall-firewalld
- nixosTests.firewall-nftables
- nixosTests.firewalld

  :white_check_mark: 1 test built:

- nixosTests.firewall

  :white_check_mark: 2 packages built:

- firewalld
- firewalld-gui
