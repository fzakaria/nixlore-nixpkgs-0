From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccls: 0.20241108 -> 0.20241108-unstable-2025-08-15
Date: Fri, 10 Oct 2025 05:40:39 +0000
Message-ID: <450565.patch.d0fbfddb1a07@nixpkgs.nixlore.dev>
In-Reply-To: <450565@nixpkgs.nixlore.dev>
References: <450565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450565/commits/d0fbfddb1a0705c7b77465e8122f7a014b009249
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to fix build error (LLVM compat).
---
 pkgs/by-name/cc/ccls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cc/ccls/package.nix b/pkgs/by-name/cc/ccls/package.nix
index 5e40d5fc0f40..bfc9554cff6b 100644
--- a/pkgs/by-name/cc/ccls/package.nix
+++ b/pkgs/by-name/cc/ccls/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ccls";
-  version = "0.20241108";
+  version = "0.20241108-unstable-2025-08-15";
 
   src = fetchFromGitHub {
     owner = "MaskRay";
     repo = "ccls";
-    rev = version;
-    sha256 = "sha256-0hZ4VnscnKYBrXy58IjeoeDxja1oNq0mNaQGPmej5BA=";
+    rev = "5660367c771345b68c4ead4a4db2d4786985bf78";
+    sha256 = "sha256-R+5pL0orUdHtquqvJa4esNmc6ETbX8WK5oJlBCSG+uI=";
   };
 
   nativeBuildInputs = [
