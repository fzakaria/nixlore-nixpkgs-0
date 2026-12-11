From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpledbus: 1.4.0 -> 1.5.0
Date: Fri, 11 Dec 2026 05:53:25 +0000
Message-ID: <600642.patch.cf18858bb2bc@nixpkgs.nixlore.dev>
In-Reply-To: <600642@nixpkgs.nixlore.dev>
References: <600642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600642/commits/cf18858bb2bc8f86345ed5fc71209be35ab61e60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpledbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simpledbus/package.nix b/pkgs/by-name/si/simpledbus/package.nix
index 0584b7c5e375..36a97d1e2b83 100644
--- a/pkgs/by-name/si/simpledbus/package.nix
+++ b/pkgs/by-name/si/simpledbus/package.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "simpledbus";
 
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "simpleble";
     repo = "SimpleBLE";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LhWL2Ukw2/rfgrHUbnH3Xbhf9y8aW99zmaxDn0vnL7c=";
+    hash = "sha256-mwRhIWg2mW/PH1ufxTzREoYX9XdNvgwekMc5dievKmw=";
   };
 
   outputs = [
