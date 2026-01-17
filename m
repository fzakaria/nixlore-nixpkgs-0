From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.40-142 -> 2.40-217, fixes CVE-2026-0915, CVE-2026-0861
Date: Sat, 17 Jan 2026 09:31:44 +0000
Message-ID: <480968.patch.3525256cc435@nixpkgs.nixlore.dev>
In-Reply-To: <480968@nixpkgs.nixlore.dev>
References: <480968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480968/commits/3525256cc43598ebdb84efcc14e633ee57a28ba8
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note for the reviewers: I used `git 2.47.2` from 24.11 to generate the
diff. Using a newer git created a slightly different format in other
parts of the patch-file which would've lead to unnecessary confusion.

Apparently we messed up one of the past glibc updates, we claim it's
still 2.40-66, but the patchset goes up to -142.
---
 .../libraries/glibc/2.40-master.patch         | 13707 ++++++++++++++++
 pkgs/development/libraries/glibc/common.nix   |     4 +-
 2 files changed, 13709 insertions(+), 2 deletions(-)

[nixlore: this patch is 519648 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/2.40-master.patch b/pkgs/development/libraries/glibc/2.40-master.patch
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3525256cc43598ebdb84efcc14e633ee57a28ba8.patch
