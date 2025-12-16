From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxmenu-data: 0.1.6 -> 0.1.7
Date: Tue, 16 Dec 2025 13:25:06 +0000
Message-ID: <471344.patch.c3ac061787bc@nixpkgs.nixlore.dev>
In-Reply-To: <471344@nixpkgs.nixlore.dev>
References: <471344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471344/commits/c3ac061787bc4c40707e9c43991098f061767d46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxmenu-data/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lx/lxmenu-data/package.nix b/pkgs/by-name/lx/lxmenu-data/package.nix
index a1679bd8a700..1a490cbab651 100644
--- a/pkgs/by-name/lx/lxmenu-data/package.nix
+++ b/pkgs/by-name/lx/lxmenu-data/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lxmenu-data";
-  version = "0.1.6";
+  version = "0.1.7";
 
   src = fetchFromGitHub {
     owner = "lxde";
     repo = "lxmenu-data";
     tag = finalAttrs.version;
-    hash = "sha256-5QdQ+7nzj7wDrfdt4GT8VW4+sHgZdE7h3cReY2pmcak=";
+    hash = "sha256-JwyJkZIJye8Mtx8yOcpxzOO1Gw0K5ZT00DGgXNqziJQ=";
   };
 
   nativeBuildInputs = [
