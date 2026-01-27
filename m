From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_candy-icons:_0-unstable-2026-01-13_=E2=86=92_0.20.1?=
Date: Tue, 27 Jan 2026 00:42:55 +0000
Message-ID: <484242.patch.a95fcb6301c0@nixpkgs.nixlore.dev>
In-Reply-To: <484242@nixpkgs.nixlore.dev>
References: <484242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484242/commits/a95fcb6301c05de8aa4ef612b29372923107e5e5
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/ca/candy-icons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
index 87fdb1706ed7..06c489710dd2 100644
--- a/pkgs/by-name/ca/candy-icons/package.nix
+++ b/pkgs/by-name/ca/candy-icons/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "candy-icons";
-  version = "0-unstable-2026-01-13";
+  version = "0.20.1"; # per https://www.opendesktop.org/p/1305251/
 
   src = fetchFromGitHub {
     owner = "EliverLara";
     repo = "candy-icons";
-    rev = "42f5c4817f47e2ef4b011080ebbb2f50a9a6955b";
-    hash = "sha256-d7jxoqWPRlNX43CdIEihT6kxvke3k8GG9CJkmlkuRNw=";
+    rev = "ade95a235a50e5ea653a02fd3773c214ac43d425";
+    hash = "sha256-XyFhC4I7Y1ppTfLs7em+hXmXx6jQ09rJxcf66EwoK7g=";
   };
 
   nativeBuildInputs = [ gtk3 ];
