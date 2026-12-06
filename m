From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cf: 1.0.0-rc.6 -> 1.0.0-rc.7
Date: Sun, 06 Dec 2026 07:38:18 +0000
Message-ID: <598234.patch.fe602effa2ce@nixpkgs.nixlore.dev>
In-Reply-To: <598234@nixpkgs.nixlore.dev>
References: <598234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598234/commits/fe602effa2ce1a2d99ffebf82bb01081d47ba520
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
index 8dcecfc3ca07..192be198a861 100644
--- a/pkgs/by-name/cf/cf/package.nix
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cf";
-  version = "1.0.0-rc.6";
+  version = "1.0.0-rc.7";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cloudflare";
     repo = "cf";
     tag = "cf@${finalAttrs.version}";
-    hash = "sha256-pgK3pTzociobzg6V44vtIqxrzuwPo7w/JweixKXKWyg=";
+    hash = "sha256-jUInQ3M2I7GdndCr0NXSb/+kt4PZCKsET25OSjd6dzQ=";
   };
 
   pnpmWorkspaces = [ "cf" ];
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-wlRBLTcBLlh+tQGQyq3mWgMQh24msPrmGTC54Ty+c8I=";
+    hash = "sha256-MuqBC5x4bcJryxOGVY4yOMmeOfHV84ZvhgaHLqj6Bdk=";
   };
 
   nativeBuildInputs = [
