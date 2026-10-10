From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotosocial: 0.22.1 -> 0.22.2
Date: Sat, 10 Oct 2026 17:51:37 +0000
Message-ID: <572559.patch.85f76d04fa6f@nixpkgs.nixlore.dev>
In-Reply-To: <572559@nixpkgs.nixlore.dev>
References: <572559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572559/commits/85f76d04fa6f96741220e11c1db64123f4ff6bab
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotosocial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index 07b2455c1e61..c65ac3fa4767 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -23,13 +23,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gotosocial";
-  version = "0.22.1";
+  version = "0.22.2";
 
   src = fetchFromCodeberg {
     owner = "superseriousbusiness";
     repo = "gotosocial";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fRMQISOYf0rGcnNBpdlDeYWO0vvVwW0UPXdeT1y0+Ec=";
+    hash = "sha256-gzTiXcDiE7QwX/xcvtLOroDd1p1TU+XyH/On00Q51gU=";
   };
 
   vendorHash = null;
