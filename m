From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tpm2-tools: use the shipped man pages instead of pandoc
Date: Tue, 03 Nov 2026 12:35:00 +0000
Message-ID: <582668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582668
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release tarball already contains the man pages, so pandoc is not needed. Checking whether pandoc can be built forces the whole Haskell package set during evaluation. See https://github.com/NixOS/nixpkgs/issues/582653.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582668
base-commit: 0d8d856ccf4be1aa8a07f7e41284a1346024c8fd
