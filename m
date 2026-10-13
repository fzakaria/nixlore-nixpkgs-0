From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lua-language-server: 3.19.1 -> 3.19.2
Date: Tue, 13 Oct 2026 10:40:36 +0000
Message-ID: <573554.patch.90503a0911a3@nixpkgs.nixlore.dev>
In-Reply-To: <573554@nixpkgs.nixlore.dev>
References: <573554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573554/commits/90503a0911a3e51e3fd3d77ccc08b5cd5615d42e
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lua-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
index 78e4996e66c0..a3a2d0b21690 100644
--- a/pkgs/by-name/lu/lua-language-server/package.nix
+++ b/pkgs/by-name/lu/lua-language-server/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lua-language-server";
-  version = "3.19.1";
+  version = "3.19.2";
 
   src = fetchFromGitHub {
     owner = "luals";
     repo = "lua-language-server";
     tag = finalAttrs.version;
-    hash = "sha256-3Sm958Fr5wn54B+aJMaK+cR/F10dPIcGvBrhjHTy2us=";
+    hash = "sha256-5faQvh+zyObOq25ExsDcp3XNZnczzHg+I2AnmQoT93c=";
     fetchSubmodules = true;
   };
 
