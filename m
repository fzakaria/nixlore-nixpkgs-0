From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`"
Date: Fri, 31 Oct 2025 10:03:53 +0000
Message-ID: <457200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457200
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#448763

Causes too much breakage, let's wait until next release

---
GitHub: https://github.com/NixOS/nixpkgs/pull/457200
base-commit: 271a9b88fa5235fffe36463667ff8ff0d5b04bfb
