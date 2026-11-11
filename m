From: "nelind" <nel.n.lindberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tranquil-pds: 0.7.1 -> 0.8.0
Date: Wed, 11 Nov 2026 21:59:31 +0000
Message-ID: <586927.patch.9c9f59068d82@nixpkgs.nixlore.dev>
In-Reply-To: <586927@nixpkgs.nixlore.dev>
References: <586927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586927/commits/9c9f59068d822d9201eb74349cd740f3c6e41a48
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tranquil-pds/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tranquil-pds/package.nix b/pkgs/by-name/tr/tranquil-pds/package.nix
index e8ca60bea274..e14b9557c4c1 100644
--- a/pkgs/by-name/tr/tranquil-pds/package.nix
+++ b/pkgs/by-name/tr/tranquil-pds/package.nix
@@ -11,15 +11,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tranquil-pds";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromTangled {
     did = "did:plc:jj6ajj6duxnlthwtnob4qyuv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qsV7AXQHITaWQ3lFGyvdukV8gcVoI4P02QWS4BsZxIQ=";
+    hash = "sha256-0/eBbeO31lCI99TNSSQlk9QaWzegpAuYyGCQMupPb9s=";
   };
 
-  cargoHash = "sha256-K4wTFCEozwqAoaFFPhN6ZgonPB1FBuFDT9mjNHumHcs=";
+  cargoHash = "sha256-r6j925a6PfVKNLg60vxKRVw4rddLsGtQ0G2/KvyGw3Q=";
 
   __structuredAttrs = true;
 
@@ -43,7 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Tranquil ATProto Personal Data Server implementation written in Rust";
     homepage = "https://tangled.org/tranquil.farm/tranquil-pds";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ nelind ];
+    maintainers = with lib.maintainers; [
+      nelind
+      pyrox0
+    ];
     mainProgram = "tranquil-server";
   };
 })
