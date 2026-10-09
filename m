From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stamp: 0-unstable-2026-09-12 -> 0-unstable-2026-10-16
Date: Fri, 09 Oct 2026 22:47:47 +0000
Message-ID: <572280.patch.2a65c7752cb5@nixpkgs.nixlore.dev>
In-Reply-To: <572280@nixpkgs.nixlore.dev>
References: <572280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572280/commits/2a65c7752cb54fd3036f11120a72c014ba6d9666
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stamp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stamp/package.nix b/pkgs/by-name/st/stamp/package.nix
index 024c3b7ab8f1..c0d76b604c16 100644
--- a/pkgs/by-name/st/stamp/package.nix
+++ b/pkgs/by-name/st/stamp/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation {
   pname = "stamp";
-  version = "0-unstable-2026-09-12";
+  version = "0-unstable-2026-10-16";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -29,8 +29,8 @@ stdenv.mkDerivation {
     domain = "gitlab.gnome.org";
     owner = "jbrummer";
     repo = "stamp";
-    rev = "0ea93b7bce71a586274a835ffeae69ebc014641b";
-    hash = "sha256-GSAYL5nw3oaHHtNX/EOOD1lkKxOPuSzlo9uaVrDupNk=";
+    rev = "75ad9f05528b92eece237565846c933dec22e79f";
+    hash = "sha256-MgiiB2vmoPybVBU3uP47TYTHOcs3NevkpgKxwFEUxpA=";
   };
 
   dontUseCmakeConfigure = true;
