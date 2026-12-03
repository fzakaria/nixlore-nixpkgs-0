From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnspec: 14.16.0 -> 14.17.0
Date: Thu, 03 Dec 2026 08:13:33 +0000
Message-ID: <596967.patch.56abf0a266b2@nixpkgs.nixlore.dev>
In-Reply-To: <596967@nixpkgs.nixlore.dev>
References: <596967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596967/commits/56abf0a266b28bfcbe0a5d5026e0fd19fa700818
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mondoohq/cnspec/compare/v14.16.0...v14.17.0

Changelog: https://github.com/mondoohq/cnspec/releases/tag/v14.17.0
---
 pkgs/by-name/cn/cnspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
index 456ce46a262b..fedf01439c20 100644
--- a/pkgs/by-name/cn/cnspec/package.nix
+++ b/pkgs/by-name/cn/cnspec/package.nix
@@ -9,18 +9,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "cnspec";
-  version = "14.16.0";
+  version = "14.17.0";
 
   src = fetchFromGitHub {
     owner = "mondoohq";
     repo = "cnspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QNzvF7hh+qY0eXPXrgC5bjnNNpGmJtBIMEnnMeiUOtw=";
+    hash = "sha256-utd3amwczzLleVu4gLT2yQDhlau6LrehhQlOhRTmJQY=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-YGQpI6I+UMtlykeDBMU5MKKQC7ziz4RG2DyH9Sd8RCg=";
+  vendorHash = "sha256-8bcTH53y4pal60hKbcyzYMxqJCgweU7SrrzTOKhgMVE=";
 
   subPackages = [ "apps/cnspec" ];
 
