From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewalld: convert bool settings to yes/no
Date: Tue, 24 Mar 2026 04:45:45 +0000
Message-ID: <502926.c4115366991@nixpkgs.nixlore.dev>
In-Reply-To: <502926@nixpkgs.nixlore.dev>
References: <502926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502926#issuecomment-4115366991
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502926 -p firewalld -p firewalld-gui -p nixosTests.firewalld -p nixosTests.firewall-firewalld -p nixosTests.firewall -p nixosTests.firewall-nftables`
Commit: [`3ddc937bee84b47489978fc275d9b642c37ea8b3`](https://github.com/NixOS/nixpkgs/commit/3ddc937bee84b47489978fc275d9b642c37ea8b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ddc937bee84b47489978fc275d9b642c37ea8b3..pull/502926/head))
Merge: [`a02fff3a2f3df10cfb182fe00b1daf73edfe0919`](https://github.com/NixOS/nixpkgs/commit/a02fff3a2f3df10cfb182fe00b1daf73edfe0919)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23473412979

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
