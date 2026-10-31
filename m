From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale: 3.25.1 -> 3.26.0
Date: Sat, 31 Oct 2026 19:39:28 +0000
Message-ID: <581508.patch.af84b502de90@nixpkgs.nixlore.dev>
In-Reply-To: <581508@nixpkgs.nixlore.dev>
References: <581508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581508/commits/af84b502de90e28ebc7633206e3a89d97992756c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vale-cli/vale/compare/v3.25.1...v3.26.0

Changelog: https://github.com/vale-cli/vale/releases/tag/v3.26.0
---
 pkgs/by-name/va/vale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
index e47fe7819027..b687c88c8798 100644
--- a/pkgs/by-name/va/vale/package.nix
+++ b/pkgs/by-name/va/vale/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "vale";
-  version = "3.25.1";
+  version = "3.26.0";
 
   subPackages = [ "cmd/vale" ];
 
@@ -18,13 +18,13 @@ buildGoModule (finalAttrs: {
     owner = "vale-cli";
     repo = "vale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ko+7JkwtnHmNdaeAq0LOjJMrUptbvOzDtGHET9xYSvE=";
+    hash = "sha256-mUABzCStq/gA8vZmqAo+1cuW5vjNyd6XRyH7VYTO4tw=";
   };
 
   # go mod vendor prunes go-tree-sitter/php/tree_sitter/ because it is
   # headers-only. see https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-cuSjULIbb7JtP0CkX4eFm9RChi3nQW46k5Ik9DyGYKk=";
+  vendorHash = "sha256-BaJcmBJj86Sohgs5mZtRnlv1h121dUD2CoKvPU4mTEA=";
 
   ldflags = [
     "-s"
