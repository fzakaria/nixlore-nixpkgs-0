From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "First-class GitHub team reviews"
Date: Tue, 28 Oct 2025 07:39:09 +0000
Message-ID: <456391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456391
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#456341, because it was not reviewed properly and introduced a ton of new bash code against our [policy](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#github-specific-code).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/456391
base-commit: c0b192e003994a869a0251f10dbcd3d7de9c509d
