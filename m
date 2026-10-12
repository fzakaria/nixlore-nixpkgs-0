From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/48] doc/rl-2611: announce Python environment splicing
Date: Mon, 12 Oct 2026 05:03:49 +0000
Message-ID: <573073.patch.257d1c980a46@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/257d1c980a46a2bb737811a73b00f54212cf54bd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index d1dc0e785353..d4760f85807a 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -410,6 +410,10 @@
 
 - The fwts efi-runtime kernel module was removed.
 
+- [`python.withPackages`](#python.withpackages-function) now supports dependency splicing for cross-compilation.
+  Environments in `nativeBuildInputs` automatically select the build-platform interpreter and Python packages,
+  so explicitly selecting `buildPackages.python3.withPackages` for these inputs is no longer necessary.
+
 - `quassel` (and by extension `quasselClient` and `quasselDaemon`) have been updated to the Qt6/KF6 migration branch.
 
 - `nextcloud35`: Added for the Nextcloud 35 major release.
