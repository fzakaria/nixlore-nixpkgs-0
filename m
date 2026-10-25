From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] staruml: 7.1.0 -> 7.1.1
Date: Sun, 25 Oct 2026 12:44:28 +0000
Message-ID: <578788.patch.b77fb31ed1b3@nixpkgs.nixlore.dev>
In-Reply-To: <578788@nixpkgs.nixlore.dev>
References: <578788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578788/commits/b77fb31ed1b31af6e24bdffce179433815bfa6a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/staruml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index 6aaeae91adc4..4ce78303c333 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -40,12 +40,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "7.1.0";
+  version = "7.1.1";
   pname = "staruml";
 
   src = fetchurl {
     url = "https://files.staruml.io/releases-v7/StarUML_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-5jJD5Nh+fw82PEdYb63nprdmcg8gr3KFN+intX5Yxl4=";
+    hash = "sha256-EzWn+FBQwWF39WVxjmniU7m8HHLX2eRzUreaZ6qrXFs=";
   };
 
   nativeBuildInputs = [
