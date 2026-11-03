From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-firewall-tool: run shellcheck as a passthru test
Date: Tue, 03 Nov 2026 13:04:27 +0000
Message-ID: <582676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582676
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking whether shellcheck can be built forces the whole Haskell package set while evaluating any NixOS system with a firewall. The check now runs in `passthru.tests`, next to the firewall NixOS tests. See #582653.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582676
base-commit: 3328cd18b2e79994485023fe926377b585cc91e6
