From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n64recomp: 0-unstable-2026-05-27 -> 0-unstable-2026-11-03
Date: Fri, 13 Nov 2026 18:50:28 +0000
Message-ID: <587801.patch.c6a3a56306f4@nixpkgs.nixlore.dev>
In-Reply-To: <587801@nixpkgs.nixlore.dev>
References: <587801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587801/commits/c6a3a56306f4f1236fd4c09d84edae7d5987e713
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n6/n64recomp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n6/n64recomp/package.nix b/pkgs/by-name/n6/n64recomp/package.nix
index f8f8a39cbf1c..5e8efa789aef 100644
--- a/pkgs/by-name/n6/n64recomp/package.nix
+++ b/pkgs/by-name/n6/n64recomp/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "n64recomp";
-  version = "0-unstable-2026-05-27";
+  version = "0-unstable-2026-11-03";
 
   src = fetchFromGitHub {
     owner = "N64Recomp";
     repo = "N64Recomp";
-    rev = "ffb39cdad1da5de07eaaa48bd1db4a89a7986771";
-    hash = "sha256-/MmRvLWxh/uaFXp0eiNdrnMKrrYQvjxmw/+/o5lXyFU=";
+    rev = "598ce2080004a5672d604dceadbda436045307b7";
+    hash = "sha256-5qSPT47WNCej4SW8MMLWG3tZfJZEPaNFjrxfEyQfkKo=";
     fetchSubmodules = true;
   };
 
