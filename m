From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgmodeler: 2.0.0 -> 2.0.1
Date: Sat, 05 Dec 2026 02:41:50 +0000
Message-ID: <597768.patch.11a282a20439@nixpkgs.nixlore.dev>
In-Reply-To: <597768@nixpkgs.nixlore.dev>
References: <597768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597768/commits/11a282a20439819a21305d60a9f20026b70cfa85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgmodeler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgmodeler/package.nix b/pkgs/by-name/pg/pgmodeler/package.nix
index f3847b1ecd7e..0eef49f3ad42 100644
--- a/pkgs/by-name/pg/pgmodeler/package.nix
+++ b/pkgs/by-name/pg/pgmodeler/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pgmodeler";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "nullptrlabs";
     repo = "pgmodeler";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-4xXtUnvW8mhUYPsICrXDIMM9+tHdq7qdRdsI7Irjw2E=";
+    sha256 = "sha256-gLGXE6P9NDP0eEy0wM1BU+lHGYXY2fjqaCp1mpytSMU=";
   };
 
   nativeBuildInputs = [
