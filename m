From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 2.5.1 -> 2.5.2
Date: Fri, 20 Nov 2026 06:08:54 +0000
Message-ID: <590746.patch.ef0e3f6b5d79@nixpkgs.nixlore.dev>
In-Reply-To: <590746@nixpkgs.nixlore.dev>
References: <590746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590746/commits/ef0e3f6b5d79a2cb02a6b7cea712ccbe76e1db16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index 19d5fa274b6f..c240e5e34c14 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "2.5.1";
+  version = "2.5.2";
 
   __structuredAttrs = true;
 
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eGYpg560f3o9/I8TckjW4JgfJfV/6vi1exx/TQr5+Yg=";
+    hash = "sha256-ZUmxodD1he2KwGqHgP6uKFsrSjVfS/8VVNsPk6V3HQQ=";
   };
 
-  cargoHash = "sha256-2LcuZ8dFzdr24d7ySuba7HvEkoryzDgufvpD2whcgPs=";
+  cargoHash = "sha256-/pJH+ECuPB10oW0ugWK0W9Zws+0FGIbyIA/SrVEHF/A=";
 
   postPatch = ''
     # Set SSL_CERT_FILE again after clearing the environment in this test, otherwise it fails
