From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dayon: 18.0.4 -> 19.0.0
Date: Sat, 07 Nov 2026 18:27:44 +0000
Message-ID: <584629.patch.ff8e85c92766@nixpkgs.nixlore.dev>
In-Reply-To: <584629@nixpkgs.nixlore.dev>
References: <584629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584629/commits/ff8e85c92766d0ed925bbe1b7c16a762e56c0d43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dayon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dayon/package.nix b/pkgs/by-name/da/dayon/package.nix
index c3420610a5af..654f36c6632f 100644
--- a/pkgs/by-name/da/dayon/package.nix
+++ b/pkgs/by-name/da/dayon/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dayon";
-  version = "18.0.4";
+  version = "19.0.0";
 
   src = fetchFromGitHub {
     owner = "RetGal";
     repo = "dayon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tAC9K19/B7LoC/DN5Hs9EKW1MpX+MHWi0E7P0ClgiFs=";
+    hash = "sha256-KhhFdFzlBJrdiX5EPnWFkaArQRoJUU54DfCjc7rCiuc=";
   };
 
   nativeBuildInputs = [
