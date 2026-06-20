From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silice: 0-unstable-2026-05-11 -> 0-unstable-2026-06-18
Date: Sat, 20 Jun 2026 02:07:25 +0000
Message-ID: <533479.patch.d4dd474f8902@nixpkgs.nixlore.dev>
In-Reply-To: <533479@nixpkgs.nixlore.dev>
References: <533479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533479/commits/d4dd474f89023ca90158b0ec7ac4354652baebe8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silice/package.nix b/pkgs/by-name/si/silice/package.nix
index 901c238185db..ba36f83afc6c 100644
--- a/pkgs/by-name/si/silice/package.nix
+++ b/pkgs/by-name/si/silice/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "silice";
-  version = "0-unstable-2026-05-11";
+  version = "0-unstable-2026-06-18";
 
   src = fetchFromGitHub {
     owner = "sylefeb";
     repo = "silice";
-    rev = "b8ac31f86176f209f591d15d56c701b4dcb65d35";
-    hash = "sha256-xN0FfL6Fof9jS+nOz/B0rRErAdJonXKITuCSq32CU+Y=";
+    rev = "620487d6b83035dd98299734c8c8fccf8f636005";
+    hash = "sha256-NT19G5I5GVa9yjSj851TGGHJTkavQz4hmgPUE+MJe3c=";
     fetchSubmodules = true;
   };
 
