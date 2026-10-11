From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-ninja: 0.2.0.2-unstable-2026-05-10 -> 0.2.0.2-unstable-2026-10-04
Date: Sun, 11 Oct 2026 01:37:40 +0000
Message-ID: <572654.patch.d0baf01bdc3f@nixpkgs.nixlore.dev>
In-Reply-To: <572654@nixpkgs.nixlore.dev>
References: <572654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572654/commits/d0baf01bdc3f93ffe56210daa7f15e50bfb0ac52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-ninja/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-ninja/package.nix b/pkgs/by-name/xd/xdg-ninja/package.nix
index f72e6d18d208..c3657e8b9571 100644
--- a/pkgs/by-name/xd/xdg-ninja/package.nix
+++ b/pkgs/by-name/xd/xdg-ninja/package.nix
@@ -11,13 +11,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "xdg-ninja";
-  version = "0.2.0.2-unstable-2026-05-10";
+  version = "0.2.0.2-unstable-2026-10-04";
 
   src = fetchFromGitHub {
     owner = "b3nj5m1n";
     repo = "xdg-ninja";
-    rev = "f2ab12bbf1cf60dc3cc9459d122811c55ba88150";
-    hash = "sha256-VNYZ9WKspAL2mUb1SDuGxv1MhOCBya7eEMJmy5H99xU=";
+    rev = "ebf481aee21326cacb87bcb628b19be53b00db82";
+    hash = "sha256-UgsB+jldwkMicmacfUHMeGPiY6QLcOHqYDuRqAx8Rdg=";
   };
 
   nativeBuildInputs = [
