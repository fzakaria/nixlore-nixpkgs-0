From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-proxy: 1.0.5 -> 2.0.0
Date: Wed, 25 Nov 2026 01:54:00 +0000
Message-ID: <592780.patch.4e22f40418e1@nixpkgs.nixlore.dev>
In-Reply-To: <592780@nixpkgs.nixlore.dev>
References: <592780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592780/commits/4e22f40418e1574763d2d0c7a5c37148f35b64bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-proxy/package.nix b/pkgs/by-name/st/stalwart-proxy/package.nix
index 400e79e502d2..36f186d3267c 100644
--- a/pkgs/by-name/st/stalwart-proxy/package.nix
+++ b/pkgs/by-name/st/stalwart-proxy/package.nix
@@ -10,15 +10,15 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proxy";
-  version = "1.0.5";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BpScQFek0T+lHjjtfXyOZDOVfEWOGpLwSkPVtljzqMc=";
+    hash = "sha256-Wl1OGxy4CKfDxqJMy8uH8S85dx4etQvEnmiEK0v7RUI=";
   };
-  cargoHash = "sha256-UTTGTxzi0y1T3+SnSNrKRCus0lnoODCtN5qRknZJ1HE=";
+  cargoHash = "sha256-NETohRBZx4eTQA4oCaPmqUebHNcCCuERO2HjT+ZRirc=";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
