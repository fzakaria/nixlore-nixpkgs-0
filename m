From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnspec: 14.15.0 -> 14.16.0
Date: Wed, 02 Dec 2026 08:35:50 +0000
Message-ID: <596491.patch.8eea34f55684@nixpkgs.nixlore.dev>
In-Reply-To: <596491@nixpkgs.nixlore.dev>
References: <596491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596491/commits/8eea34f55684d6e53b2c4d0c49a243bee38a80cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mondoohq/cnspec/compare/v14.15.0...v14.16.0

Changelog: https://github.com/mondoohq/cnspec/releases/tag/v14.16.0
---
 pkgs/by-name/cn/cnspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
index d7440db2f973..456ce46a262b 100644
--- a/pkgs/by-name/cn/cnspec/package.nix
+++ b/pkgs/by-name/cn/cnspec/package.nix
@@ -9,18 +9,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "cnspec";
-  version = "14.15.0";
+  version = "14.16.0";
 
   src = fetchFromGitHub {
     owner = "mondoohq";
     repo = "cnspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JXw58JFTS+yR21V8jsDv/7Gi4QPoT/YdCWjZ3Hfs408=";
+    hash = "sha256-QNzvF7hh+qY0eXPXrgC5bjnNNpGmJtBIMEnnMeiUOtw=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-YJTxbbfpPvdxzt5FdiGBATSSKT9uilIO6Wi6r4CyFr0=";
+  vendorHash = "sha256-YGQpI6I+UMtlykeDBMU5MKKQC7ziz4RG2DyH9Sd8RCg=";
 
   subPackages = [ "apps/cnspec" ];
 
