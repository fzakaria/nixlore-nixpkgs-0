From: "CherryKitten" <sammy@cherrykitten.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotosocial: 0.22.2 -> 0.22.3
Date: Sun, 01 Nov 2026 15:23:49 +0000
Message-ID: <581803.patch.106c96592617@nixpkgs.nixlore.dev>
In-Reply-To: <581803@nixpkgs.nixlore.dev>
References: <581803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581803/commits/106c96592617c45f8657c439c896be179d2b5159
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotosocial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index c65ac3fa4767..dbd5ac0c5775 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -23,13 +23,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gotosocial";
-  version = "0.22.2";
+  version = "0.22.3";
 
   src = fetchFromCodeberg {
     owner = "superseriousbusiness";
     repo = "gotosocial";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gzTiXcDiE7QwX/xcvtLOroDd1p1TU+XyH/On00Q51gU=";
+    hash = "sha256-kDFfM47FQzZzkMUEPnYFi0Frm2DNL240O3T4qggYn8I=";
   };
 
   vendorHash = null;
