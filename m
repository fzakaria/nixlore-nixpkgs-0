From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperion-ng: 2.1.1 -> 2.2.1
Date: Sun, 12 Jul 2026 07:34:17 +0000
Message-ID: <540977.patch.29472c31e709@nixpkgs.nixlore.dev>
In-Reply-To: <540977@nixpkgs.nixlore.dev>
References: <540977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540977/commits/29472c31e709214a8d44253b7809da87e45ee219
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperion-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyperion-ng/package.nix b/pkgs/by-name/hy/hyperion-ng/package.nix
index a0940a96497a..a01283a9da08 100644
--- a/pkgs/by-name/hy/hyperion-ng/package.nix
+++ b/pkgs/by-name/hy/hyperion-ng/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hyperion.ng";
-  version = "2.1.1";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "hyperion-project";
     repo = "hyperion.ng";
     rev = version;
-    hash = "sha256-lKLXgOrXp8DLmlpQe/33A30l4K9VX8P0q2LUA+lLYws=";
+    hash = "sha256-3kdfJSJgBSCiIJ+Cq5TKUQtfPmpGxgJgiGn1P87K/ds=";
     # needed for `dependencies/external/`:
     # * rpi_ws281x` - not possible to use as a "system" lib
     # * qmdnsengine - not in nixpkgs yet
