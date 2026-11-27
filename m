From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudquery: 6.51.0 -> 6.51.1
Date: Fri, 27 Nov 2026 21:13:05 +0000
Message-ID: <594342.patch.f1d3b7bc8a1d@nixpkgs.nixlore.dev>
In-Reply-To: <594342@nixpkgs.nixlore.dev>
References: <594342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594342/commits/f1d3b7bc8a1dba32b5f3ca817354bf3003274d8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudquery/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
index 325929760411..b02370aea56a 100644
--- a/pkgs/by-name/cl/cloudquery/package.nix
+++ b/pkgs/by-name/cl/cloudquery/package.nix
@@ -85,19 +85,19 @@ lib.makeOverridable (
   finalAttrs:
   buildGoModule (cliAttrs: {
     pname = "cloudquery";
-    version = "6.51.0";
+    version = "6.51.1";
     __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "cloudquery";
       repo = "cloudquery";
       tag = "v${cliAttrs.version}";
-      hash = "sha256-/gumCPuPm1lWaqy6MhRoHwIeuk1+jK9E6yMQvSUeb4g=";
+      hash = "sha256-7I2A3JngSRPmzgaQallrSfxti1jvF5rs2hhSKPeg+f0=";
     };
 
     modRoot = "cli";
 
-    vendorHash = "sha256-gNvSSFX7iJwXYoaqisw9byly1ikYyng4H7jrFqzrdEM=";
+    vendorHash = "sha256-UhQh0y/a9ZcAZGJHuLTpxArVf5rX1WUsyagKLYBPQ8U=";
 
     subPackages = [
       "."
