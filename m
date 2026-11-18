From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddhx: 0.14.0 -> 0.14.1
Date: Wed, 18 Nov 2026 05:10:25 +0000
Message-ID: <589756.patch.f0eb466aa298@nixpkgs.nixlore.dev>
In-Reply-To: <589756@nixpkgs.nixlore.dev>
References: <589756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589756/commits/f0eb466aa298e90e93514518681df4454de8af15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddhx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddhx/package.nix b/pkgs/by-name/dd/ddhx/package.nix
index f5645db89ec9..defe3c932438 100644
--- a/pkgs/by-name/dd/ddhx/package.nix
+++ b/pkgs/by-name/dd/ddhx/package.nix
@@ -5,13 +5,13 @@
 }:
 buildDubPackage (finalAttrs: {
   pname = "ddhx";
-  version = "0.14.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "dd86k";
     repo = "ddhx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gO6oXVkEfcgWIA2phap3JOOh9t3JpKi+BINeXdcmFTA=";
+    hash = "sha256-mBcIYLZsVwB2Q4Z54T2nM1X94cp1QIQ655Xs3yvaqEU=";
   };
 
   dubLock.dependencies = { };
