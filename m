From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webdis: 0.1.23 -> 0.1.25
Date: Sun, 03 May 2026 12:33:38 +0000
Message-ID: <516093.patch.b9a006be612e@nixpkgs.nixlore.dev>
In-Reply-To: <516093@nixpkgs.nixlore.dev>
References: <516093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516093/commits/b9a006be612e624290ee4baa2bfb79c43580ad05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webdis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webdis/package.nix b/pkgs/by-name/we/webdis/package.nix
index 48a696c4180d..7a2663a87efa 100644
--- a/pkgs/by-name/we/webdis/package.nix
+++ b/pkgs/by-name/we/webdis/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "webdis";
-  version = "0.1.23";
+  version = "0.1.25";
 
   src = fetchFromGitHub {
     owner = "nicolasff";
     repo = "webdis";
     rev = finalAttrs.version;
-    hash = "sha256-eFUI3RDDrEI1bV+SfTVsIO6yjswK7tzgNsNepoo7DQ4=";
+    hash = "sha256-mal8zeWSIJrA5WgNE+A6AMASTMW0u+P6Hj774d1ZF/8=";
   };
 
   buildInputs = [
