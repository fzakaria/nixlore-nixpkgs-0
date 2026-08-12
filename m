From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ventoy: 1.1.12 -> 1.1.17
Date: Wed, 12 Aug 2026 22:56:49 +0000
Message-ID: <552054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552054
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ventoy/Ventoy/releases/tag/v1.1.17

Also regenerates the nixos-sanitization patch's `Ventoy2Disk.sh` hunk: upstream dropped the trailing `$OLDDIR` cd-back block in this release, so the 1.1.12-based hunk no longer applied.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552054
base-commit: 592c38b175d0c7bb9ccf1eb3b80872a7bba5f125
