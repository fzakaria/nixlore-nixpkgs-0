From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aqua: 2.62.2 -> 2.67.0-lock.0
Date: Tue, 17 Nov 2026 10:41:11 +0000
Message-ID: <589456.patch.9415ed4aec72@nixpkgs.nixlore.dev>
In-Reply-To: <589456@nixpkgs.nixlore.dev>
References: <589456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589456/commits/9415ed4aec7273f5800910daac03b042ceb1b329
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aquaproj/aqua/compare/refs/tags/v2.62.2...v2.67.0-lock.0

Changelog: https://github.com/aquaproj/aqua/releases/tag/v2.67.0-lock.0
---
 pkgs/by-name/aq/aqua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aq/aqua/package.nix b/pkgs/by-name/aq/aqua/package.nix
index 6b9e3ece9408..68f6816a9fea 100644
--- a/pkgs/by-name/aq/aqua/package.nix
+++ b/pkgs/by-name/aq/aqua/package.nix
@@ -13,7 +13,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "aqua";
-  version = "2.62.2";
+  version = "2.67.0-lock.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "aquaproj";
     repo = "aqua";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kwa7u4UvJ4yq0MKQUz/hF+I4GLZhX+Kzx3PMivfdOpI=";
+    hash = "sha256-FYADXXmgGajYVPEgC3BRUejGsCxxVU3V+nmdfz0M+Yw=";
   };
 
-  vendorHash = "sha256-4m0v1zLgtHq2kMg6Y/a0EytY+jE17A2qbbR1gZ4qTBs=";
+  vendorHash = "sha256-9EfrHa5UZoDgUshTjsy3mpkKUHBmSOuZnT5SAsCNWTA=";
 
   subPackages = [ "cmd/aqua" ];
 
