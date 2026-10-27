From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 2.0.0 -> 2.3.3
Date: Tue, 27 Oct 2026 07:23:07 +0000
Message-ID: <579568.patch.918c2879365c@nixpkgs.nixlore.dev>
In-Reply-To: <579568@nixpkgs.nixlore.dev>
References: <579568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579568/commits/918c2879365c30840ec3f347bf951ae466f480ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index 2f22e478296c..1292342b106a 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "2.0.0";
+  version = "2.3.3";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6WdDnCzCoOzndHaYhEM7YOeLE9RyJghXaZkw4wbldss=";
+    hash = "sha256-pk/ak21mY+k0TNoH7SaVVWysdGmhwfSvaNFJFoGSbFU=";
   };
 
-  cargoHash = "sha256-M7PqzXi3RVqDSoCUQlRfqRNey7/LayMEDLmgTEqcdRQ=";
+  cargoHash = "sha256-8OEL9r+yKBjfEeaenQ1B14NvLJeq5alnmZIoD1v5e4Y=";
 
   checkType = "debug";
   dontUseCargoParallelTests = true;
