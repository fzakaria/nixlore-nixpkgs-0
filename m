From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudquery: 6.43.0 -> 6.51.0
Date: Mon, 16 Nov 2026 11:17:55 +0000
Message-ID: <588971.patch.cab921e13de1@nixpkgs.nixlore.dev>
In-Reply-To: <588971@nixpkgs.nixlore.dev>
References: <588971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588971/commits/cab921e13de1f0c047062d9f24014ec0b512f5c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudquery/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
index b23de79af2ea..325929760411 100644
--- a/pkgs/by-name/cl/cloudquery/package.nix
+++ b/pkgs/by-name/cl/cloudquery/package.nix
@@ -85,19 +85,19 @@ lib.makeOverridable (
   finalAttrs:
   buildGoModule (cliAttrs: {
     pname = "cloudquery";
-    version = "6.43.0";
+    version = "6.51.0";
     __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "cloudquery";
       repo = "cloudquery";
       tag = "v${cliAttrs.version}";
-      hash = "sha256-wTuMBiKjvG4bfH3gSIjG9cV6dsZ4Vn1QuLeiHTZT+qM=";
+      hash = "sha256-/gumCPuPm1lWaqy6MhRoHwIeuk1+jK9E6yMQvSUeb4g=";
     };
 
     modRoot = "cli";
 
-    vendorHash = "sha256-F8iQmZ0n/rPmcDO+3SNLC4s4CRB/0HA45pGM+Nf6g2g=";
+    vendorHash = "sha256-gNvSSFX7iJwXYoaqisw9byly1ikYyng4H7jrFqzrdEM=";
 
     subPackages = [
       "."
