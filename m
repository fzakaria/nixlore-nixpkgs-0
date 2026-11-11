From: "nelind" <nel.n.lindberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tranquil-pds-fronted: 0.7.0 -> 0.8.0
Date: Wed, 11 Nov 2026 21:59:32 +0000
Message-ID: <586927.patch.320302b90bae@nixpkgs.nixlore.dev>
In-Reply-To: <586927@nixpkgs.nixlore.dev>
References: <586927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586927/commits/320302b90bae9c7d64bc3447218b01b3319bfe32
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tranquil-pds-frontend/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tranquil-pds-frontend/package.nix b/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
index b353d6dfb55f..4bea828e5005 100644
--- a/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
+++ b/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
@@ -12,12 +12,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tranquil-frontend";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromTangled {
     did = "did:plc:jj6ajj6duxnlthwtnob4qyuv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qsV7AXQHITaWQ3lFGyvdukV8gcVoI4P02QWS4BsZxIQ=";
+    hash = "sha256-0/eBbeO31lCI99TNSSQlk9QaWzegpAuYyGCQMupPb9s=";
   };
   sourceRoot = "${finalAttrs.src.name}/frontend";
 
@@ -58,6 +58,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "First party frontend for the Tranquil PDS implementation";
     homepage = "https://tangled.org/tranquil.farm/tranquil-pds";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ nelind ];
+    maintainers = with lib.maintainers; [
+      nelind
+      pyrox0
+    ];
   };
 })
