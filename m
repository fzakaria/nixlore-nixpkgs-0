From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clashmi: 1.0.12.162 -> 1.0.15.191
Date: Fri, 21 Nov 2025 16:09:15 +0000
Message-ID: <463794.patch.10d1940e64be@nixpkgs.nixlore.dev>
In-Reply-To: <463794@nixpkgs.nixlore.dev>
References: <463794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463794/commits/10d1940e64be6913d075cd3d584d1754dcfb4b16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clashmi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clashmi/package.nix b/pkgs/by-name/cl/clashmi/package.nix
index e0c9616d9299..810d3a302eff 100644
--- a/pkgs/by-name/cl/clashmi/package.nix
+++ b/pkgs/by-name/cl/clashmi/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clashmi";
-  version = "1.0.12.162";
+  version = "1.0.15.191";
 
   src = fetchurl {
     url = "https://github.com/KaringX/clashmi/releases/download/v${finalAttrs.version}/clashmi_${finalAttrs.version}_linux_amd64.deb";
-    hash = "sha256-Nb37SAeOLGCixiXOqsVBzlRcQAM5U90RYLthBZlMb9c=";
+    hash = "sha256-P23H3OUIcDhVQ7dOLbB2uyZnbxh+6zurGeg0/wpPeHk=";
   };
 
   nativeBuildInputs = [
