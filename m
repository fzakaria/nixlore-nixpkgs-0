From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saucectl: 0.215.0 -> 0.216.0
Date: Wed, 30 Sep 2026 13:49:25 +0000
Message-ID: <568669.patch.7cd70359fcaf@nixpkgs.nixlore.dev>
In-Reply-To: <568669@nixpkgs.nixlore.dev>
References: <568669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568669/commits/7cd70359fcafb91da7b9dca75e49720f8740bfe6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saucectl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saucectl/package.nix b/pkgs/by-name/sa/saucectl/package.nix
index 241cb9857dcc..e6e46a97a431 100644
--- a/pkgs/by-name/sa/saucectl/package.nix
+++ b/pkgs/by-name/sa/saucectl/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "saucectl";
-  version = "0.215.0";
+  version = "0.216.0";
 
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "saucelabs";
     repo = "saucectl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7FM4qzzp98XJ9xeeIbdZ+GsU225YECb5erg0P6ezdiA=";
+    hash = "sha256-QQM/Gd2ySpgSSdPjPDDew0eeBYyTiEcicAbOK0rkuUk=";
   };
 
   ldflags = [
