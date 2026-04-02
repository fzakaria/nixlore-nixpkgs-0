From: "Ben Lewis" <johnbenjaminlewis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogcli: 0.11.0 -> 0.12.0
Date: Thu, 02 Apr 2026 16:37:03 +0000
Message-ID: <506056.patch.589d5fba2c9c@nixpkgs.nixlore.dev>
In-Reply-To: <506056@nixpkgs.nixlore.dev>
References: <506056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506056/commits/589d5fba2c9c45fa1867ce02386f1017f8d6ad0e
X-GitHub-Login: johnbenjaminlewis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/steipete/gogcli/releases/tag/v0.12.0

Changelog: https://github.com/steipete/gogcli/blob/main/CHANGELOG.md#0120---2026-03-09

Refresh src/vendor hashes, add meta.changelog, and set ldflags date to
the v0.12.0 tag commit time
---
 pkgs/by-name/go/gogcli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index 5d7d9c06b5d6..77386f6beccf 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gogcli";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "steipete";
     repo = "gogcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hJU40ysjRx4p9SWGmbhhpToYCpk3DcMAWCnKqxHRmh0=";
+    hash = "sha256-KtjqZLR4Uf77865IGHFmcjwpV8GWkiaV7fBeTrsx93E=";
   };
 
-  vendorHash = "sha256-WGRlv3UsK3SVBQySD7uZ8+FiRl03p0rzjBm9Se1iITs=";
+  vendorHash = "sha256-8RKzJq4nlg7ljPw+9mtiv0is6MeVtkMEiM2UUdKPP3U=";
 
   subPackages = [ "cmd/gog" ];
 
@@ -37,6 +37,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "CLI tool for interacting with Google APIs (Gmail, Calendar, Drive, and more)";
     homepage = "https://github.com/steipete/gogcli";
+    changelog = "https://github.com/steipete/gogcli/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ macalinao ];
     mainProgram = "gog";
