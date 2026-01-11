From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clashmi: 1.0.15.191 -> 1.0.16.204
Date: Sun, 11 Jan 2026 17:04:12 +0000
Message-ID: <479092.patch.08d43be6c7ad@nixpkgs.nixlore.dev>
In-Reply-To: <479092@nixpkgs.nixlore.dev>
References: <479092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479092/commits/08d43be6c7adf4c8760196ed7893d0d83123b6f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clashmi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clashmi/package.nix b/pkgs/by-name/cl/clashmi/package.nix
index 810d3a302eff..dfb5d0a28d68 100644
--- a/pkgs/by-name/cl/clashmi/package.nix
+++ b/pkgs/by-name/cl/clashmi/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clashmi";
-  version = "1.0.15.191";
+  version = "1.0.16.204";
 
   src = fetchurl {
     url = "https://github.com/KaringX/clashmi/releases/download/v${finalAttrs.version}/clashmi_${finalAttrs.version}_linux_amd64.deb";
-    hash = "sha256-P23H3OUIcDhVQ7dOLbB2uyZnbxh+6zurGeg0/wpPeHk=";
+    hash = "sha256-IOCrk4dl9BYf8rzhgXmRAaFP4pzsJMx6i2zTg/NpOCQ=";
   };
 
   nativeBuildInputs = [
