From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase: 6.5.1 -> 6.6.3
Date: Sat, 06 Jun 2026 19:48:15 +0000
Message-ID: <528922.patch.4f5270f6975a@nixpkgs.nixlore.dev>
In-Reply-To: <528922@nixpkgs.nixlore.dev>
References: <528922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528922/commits/4f5270f6975a93f5fc761e4872dbbe8d1988c161
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index 0053edce69e9..a6c2c2d7c812 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -8,7 +8,7 @@
 
 buildGoModule rec {
   pname = "keybase";
-  version = "6.5.1";
+  version = "6.6.3";
 
   modRoot = "go";
   subPackages = [
@@ -22,9 +22,9 @@ buildGoModule rec {
     owner = "keybase";
     repo = "client";
     rev = "v${version}";
-    hash = "sha256-B3vedsxQM4FDZVpkMKR67DF7FtaTPhGIJ1e2lViKYzg=";
+    hash = "sha256-TRDJINzuObgn6JWZ9CoHWxKO23I9sceDlB4MmnqlOvw=";
   };
-  vendorHash = "sha256-uw1tiaYoMpMXCYt5bPL5OBbK09PJmAQYQDrDwuPShxU=";
+  vendorHash = "sha256-OGavtp0vYqK0D4P+ypVyEF8GsvDvfIDQXsjlKmpKJJ4=";
 
   patches = [
     (replaceVars ./fix-paths-keybase.patch {
