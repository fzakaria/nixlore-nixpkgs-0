From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprshade: 4.0.1 -> 5.0.0
Date: Mon, 06 Jul 2026 01:13:11 +0000
Message-ID: <538829.patch.6bdf6e49cac3@nixpkgs.nixlore.dev>
In-Reply-To: <538829@nixpkgs.nixlore.dev>
References: <538829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538829/commits/6bdf6e49cac3872d210c4bf625f7372999564f75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprshade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprshade/package.nix b/pkgs/by-name/hy/hyprshade/package.nix
index 79f4342066c0..b0081e56f393 100644
--- a/pkgs/by-name/hy/hyprshade/package.nix
+++ b/pkgs/by-name/hy/hyprshade/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "hyprshade";
-  version = "4.0.1";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "loqusion";
     repo = "hyprshade";
     tag = finalAttrs.version;
-    hash = "sha256-zK8i2TePJ4cEtGXe/dssHWg+ioCTo1NyqzInQhMaB8w=";
+    hash = "sha256-ou4Iy040DozrlJuaYh3h2iNdUEw3amsCuAEEVHah+no=";
   };
 
   nativeBuildInputs = [
