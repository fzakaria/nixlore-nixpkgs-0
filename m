From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] firewalld: 2.4.0 -> 2.4.2 & clean up
Date: Fri, 12 Jun 2026 08:31:31 +0000
Message-ID: <530978.c4689146208@nixpkgs.nixlore.dev>
In-Reply-To: <530978@nixpkgs.nixlore.dev>
References: <530978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530978#issuecomment-4689146208
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 530978 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`8de7d07b79e255548f29aa7427a085b9d42cad46`](https://github.com/NixOS/nixpkgs/commit/8de7d07b79e255548f29aa7427a085b9d42cad46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8de7d07b79e255548f29aa7427a085b9d42cad46..pull/530978/head))
Merge: [`5f39e107ec2b8cc924a1ebcb93cfac34504e68ce`](https://github.com/NixOS/nixpkgs/commit/5f39e107ec2b8cc924a1ebcb93cfac34504e68ce)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27403934774

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- firewalld
- firewalld-gui
- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

  :white_check_mark: 2 packages built:

- firewalld
- firewalld-gui

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld
