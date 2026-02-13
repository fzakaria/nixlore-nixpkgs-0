From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okta-aws-cli: 2.5.3 -> 2.6.0
Date: Fri, 13 Feb 2026 09:59:24 +0000
Message-ID: <490061.patch.6646970c3408@nixpkgs.nixlore.dev>
In-Reply-To: <490061@nixpkgs.nixlore.dev>
References: <490061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490061/commits/6646970c3408ec1df9a85151ff6ede6001af1125
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/okta-aws-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ok/okta-aws-cli/package.nix b/pkgs/by-name/ok/okta-aws-cli/package.nix
index 5484a14fed78..2485d3a79ad8 100644
--- a/pkgs/by-name/ok/okta-aws-cli/package.nix
+++ b/pkgs/by-name/ok/okta-aws-cli/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "okta-aws-cli";
-  version = "2.5.3";
+  version = "2.6.0";
 
   subPackages = [ "cmd/okta-aws-cli" ];
 
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "okta";
     repo = "okta-aws-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-l9sbkMcL35GezqJc1z4+1cTvJkyyCrI0NaNdVvmTSB0=";
+    sha256 = "sha256-NiW0wclSL9QLPiP4zZ9/CohrRBp2rn5CblqrsKVNJK8=";
   };
 
-  vendorHash = "sha256-MnK0zCwPOTzsPrkULEYwnmIBmVrPiwK2yDr3tqVHHRY=";
+  vendorHash = "sha256-MEtwJZWadQcKAdJS5LhGdIJV2OZKoRJRu87o4J6sruU=";
 
   ldflags = [
     "-s"
