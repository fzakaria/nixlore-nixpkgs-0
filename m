From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mvfst: 2025.10.13.00 -> 2025.11.17.00
Date: Mon, 06 Oct 2025 22:37:00 +0000
Message-ID: <449275.patch.63fbc510cb1c@nixpkgs.nixlore.dev>
In-Reply-To: <449275@nixpkgs.nixlore.dev>
References: <449275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449275/commits/63fbc510cb1cbd74f5e4c3ffb7ae4727a646bae5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mv/mvfst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index 65952f295588..d0012318131b 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mvfst";
-  version = "2025.10.13.00";
+  version = "2025.11.17.00";
 
   outputs = [
     "bin"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "mvfst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bsg+Zqv+aEDH6r6lZazCG25Wj2zG/VSgpmEOKrb44/k=";
+    hash = "sha256-b8RZyYIdO2/0DiecE4s2P48p1X6Gjo2FxRgYC+bupQ4=";
   };
 
   patches = [
