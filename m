From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnspec: 14.14.0 -> 14.15.0
Date: Tue, 01 Dec 2026 07:59:16 +0000
Message-ID: <595999.patch.e0e1cba09235@nixpkgs.nixlore.dev>
In-Reply-To: <595999@nixpkgs.nixlore.dev>
References: <595999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595999/commits/e0e1cba09235b08068931da0de6d4a477d0a828a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mondoohq/cnspec/compare/v14.14.0...v14.15.0

Changelog: https://github.com/mondoohq/cnspec/releases/tag/v14.15.0
---
 pkgs/by-name/cn/cnspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
index 488f96fba5a5..d7440db2f973 100644
--- a/pkgs/by-name/cn/cnspec/package.nix
+++ b/pkgs/by-name/cn/cnspec/package.nix
@@ -9,18 +9,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "cnspec";
-  version = "14.14.0";
+  version = "14.15.0";
 
   src = fetchFromGitHub {
     owner = "mondoohq";
     repo = "cnspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p3EwDqJm58DP31AuR8PSHn2uKJzlcLuh1MMzUi8maas=";
+    hash = "sha256-JXw58JFTS+yR21V8jsDv/7Gi4QPoT/YdCWjZ3Hfs408=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-wI0C1a0vaNRnaur/Kze7jtOWqRN4/ELsSovaDysDXqQ=";
+  vendorHash = "sha256-YJTxbbfpPvdxzt5FdiGBATSSKT9uilIO6Wi6r4CyFr0=";
 
   subPackages = [ "apps/cnspec" ];
 
