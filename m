From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] fetchurl: add mirror for registry.npmjs.org
Date: Sat, 28 Mar 2026 11:38:31 +0000
Message-ID: <504349.patch.b4368fcc9982@nixpkgs.nixlore.dev>
In-Reply-To: <504349@nixpkgs.nixlore.dev>
References: <504349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504349/commits/b4368fcc9982234fef47e934400de1b54bfea6d2
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow replacing the mirror in corporate environments using
NIX_MIRRORS_npm

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/fetchurl/mirrors.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index f9f5b25557d2..97e50325e5cb 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -140,6 +140,11 @@
     "https://archive.mozilla.org/pub/"
   ];
 
+  # JavaScript packages
+  npm = [
+    "https://registry.npmjs.org/"
+  ];
+
   # OSDN (formerly SourceForge.jp)
   osdn = [
     "https://osdn.dl.osdn.jp/"
