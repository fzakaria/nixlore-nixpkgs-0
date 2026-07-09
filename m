From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "hdrhistogram_c: 0.11.9 -> 0.11.10"
Date: Thu, 09 Jul 2026 19:23:57 +0000
Message-ID: <540091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540091
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#538019. See https://github.com/NixOS/nixpkgs/pull/538019#issuecomment-4928744686 for why, this was an accidental mass rebuild shipped straight to master. If I'm right, this should complain about many rebuilds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540091
base-commit: f86dd1f076c267cf9300075002e658150becaaa2
