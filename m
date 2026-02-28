From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2026-02-20 -> 11.7-unstable-2026-02-27
Date: Sat, 28 Feb 2026 00:23:44 +0000
Message-ID: <495037.patch.967403879c12@nixpkgs.nixlore.dev>
In-Reply-To: <495037@nixpkgs.nixlore.dev>
References: <495037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495037/commits/967403879c125c0ee0796c6a525a220c4606a4cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 1f6f75f1a1db..a0b8cc669ff3 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2026-02-20";
+  version = "11.7-unstable-2026-02-27";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "d4abc485036d30b65bc80ef041690a1d1fc371c8";
-    hash = "sha256-nJskuS4WM58na0ohsNppqKiOLa98TInXkaWvPzhctoY=";
+    rev = "762eed4ddfc1134f8b18b74a0cc39434a65bc64c";
+    hash = "sha256-3ww14LOWres0HA/4TRNMmNFkaFVqXBOrpsJgFv6qaYY=";
   };
 
   buildInputs =
