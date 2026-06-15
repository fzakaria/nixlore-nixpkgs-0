From: "Martins3" <Martins3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Mon, 15 Jun 2026 03:28:36 +0000
Message-ID: <531858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858
X-GitHub-Login: Martins3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the Linux kernel crash analysis utility.

- Built successfully on x86_64-linux
- Tested basic invocation: crash --version / crash --help
- Enabled lzo, snappy and zstd compression support to match makedumpfile capabilities.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531858
base-commit: 32ec6652750ef4736077d008430f5d518bf10af6
