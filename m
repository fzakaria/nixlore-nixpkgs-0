From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2026-08-09 -> 0.1-unstable-2026-08-16
Date: Tue, 25 Aug 2026 23:38:57 +0000
Message-ID: <556566.patch.cf7c3832db60@nixpkgs.nixlore.dev>
In-Reply-To: <556566@nixpkgs.nixlore.dev>
References: <556566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556566/commits/cf7c3832db60c2a166113644b843da36e5ccf372
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index 933c85850636..769c815f2e2e 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2026-08-09";
+  version = "0.1-unstable-2026-08-16";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "a57bef12267fcb769aadd3faece801a0351a99f8";
-    hash = "sha256-zKiBm+ofk12/diOWoGt5Z9bC45u1YIncyT2YQJPxOs0=";
+    rev = "f60cdc3da1828a11debb289def9a7001fa32a8c6";
+    hash = "sha256-PDksslME/hkeMDZBnW9kNi0uDAQaPntjNu39pNVHOe4=";
   };
 
   nativeBuildInputs = [
