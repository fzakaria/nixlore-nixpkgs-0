From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro-shaders-slang: 0-unstable-2026-08-25 -> 0-unstable-2026-11-04
Date: Thu, 05 Nov 2026 07:59:09 +0000
Message-ID: <583506.patch.a5e42723a4b8@nixpkgs.nixlore.dev>
In-Reply-To: <583506@nixpkgs.nixlore.dev>
References: <583506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583506/commits/a5e42723a4b808b9ab8403445fe0794ce5179d9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretro-shaders-slang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
index 2dbf10b50779..01c1dcf389a1 100644
--- a/pkgs/by-name/li/libretro-shaders-slang/package.nix
+++ b/pkgs/by-name/li/libretro-shaders-slang/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "libretro-shaders-slang";
-  version = "0-unstable-2026-08-25";
+  version = "0-unstable-2026-11-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "slang-shaders";
-    rev = "4812a82f6c9a11cc8b5a7447040a98c9fc80c00e";
-    hash = "sha256-SDjxvbhF4y1JBrwsHYhbjhM3YYbkY2YLmmRMG4CmADk=";
+    rev = "3685eda59ffd2ebe1b12cc4640581dc23552ce88";
+    hash = "sha256-C3JIp+6Xsj6cY66W437m2oEodU9uLl9N9QQFuM3TyY8=";
   };
 
   dontConfigure = true;
