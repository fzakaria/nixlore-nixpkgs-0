From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cri-o-unwrapped: 1.36.0 -> 1.36.6
Date: Tue, 22 Sep 2026 06:39:24 +0000
Message-ID: <565755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565755
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport to release-26.05. Bumps CRI-O from 1.36.0 to 1.36.6, fixing:

- CVE-2026-92574: checkpoint restore bypasses destination security context (CVSS 8.8)
- CVE-2026-15801: insufficient validation during container checkpoint restore (CVSS 8.0)

Fixes https://github.com/NixOS/nixpkgs/issues/565745
Fixes https://github.com/NixOS/nixpkgs/issues/565741

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565755
base-commit: 09bfd35a7856c47052d938dab3dfca0f4be6422d
