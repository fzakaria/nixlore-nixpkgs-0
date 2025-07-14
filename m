From: "Antonio Sarcevic" <sarcevicantonio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update r2modman
Date: Mon, 14 Jul 2025 20:50:44 +0000
Message-ID: <425202.patch.3d53564e55f3@nixpkgs.nixlore.dev>
In-Reply-To: <425202@nixpkgs.nixlore.dev>
References: <425202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425202/commits/3d53564e55f332c54a4e7de77937d834317eb86d
X-GitHub-Login: SarcevicAntonio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r2/r2modman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index 8ff252ef6fdf..e75de2be1bd2 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "r2modman";
-  version = "3.1.58";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "ebkr";
     repo = "r2modmanPlus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ICLKkhgEi0ThWHLgm9fr0QXXtWMCAOJ6nkD66JR8XMo=";
+    hash = "";
   };
 
   offlineCache = fetchYarnDeps {
