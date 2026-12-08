From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro-shaders-slang: 0-unstable-2026-11-29 -> 0-unstable-2026-12-04
Date: Tue, 08 Dec 2026 17:13:56 +0000
Message-ID: <599495.patch.bf9b89871f9a@nixpkgs.nixlore.dev>
In-Reply-To: <599495@nixpkgs.nixlore.dev>
References: <599495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599495/commits/bf9b89871f9a20028a8fefe9ec62e56a3c8d5728
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretro-shaders-slang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
index 31c93af6f40e..1e723205d5e9 100644
--- a/pkgs/by-name/li/libretro-shaders-slang/package.nix
+++ b/pkgs/by-name/li/libretro-shaders-slang/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "libretro-shaders-slang";
-  version = "0-unstable-2026-11-29";
+  version = "0-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "slang-shaders";
-    rev = "5abc83746610d90cced73d6fbe66538a2335fee1";
-    hash = "sha256-CSUHHqG8FcvBtTepR+o+TEwYwptHWscnfWeup9JMIwg=";
+    rev = "04d615b86b236e391a12306cb5feefc68d408e3c";
+    hash = "sha256-tS4KkI9DiL1LO91EGEc65C81zZ1UKizrjjWL7bfWOSg=";
   };
 
   dontConfigure = true;
