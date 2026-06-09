From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: busybox: make all tests pass
Date: Tue, 09 Jun 2026 07:06:22 +0000
Message-ID: <529790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529790
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the busybox test suite [disables some tests](https://github.com/NixOS/nixpkgs/blob/3a9d046b5027d3f9f3823fcce77ef06342e75675/pkgs/os-specific/linux/busybox/default.nix#L244). We need to find out the root cause of the failures and re-enable them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529790
