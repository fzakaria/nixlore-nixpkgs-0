From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium-hsts-preload-list: 157.0.8103.0 -> 158.0.8122.1
Date: Sun, 25 Oct 2026 02:55:44 +0000
Message-ID: <578609.patch.cf9225d3b233@nixpkgs.nixlore.dev>
In-Reply-To: <578609@nixpkgs.nixlore.dev>
References: <578609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578609/commits/cf9225d3b2336875ea5deec4e367f9ee4c8ed5d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromium-hsts-preload-list/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
index 6227940c0447..725ab40e2b67 100644
--- a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
+++ b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "chromium-hsts-preload-list";
-  version = "157.0.8103.0";
+  version = "158.0.8122.1";
 
   src = fetchurl {
     url = "https://raw.github.com/chromium/chromium/${finalAttrs.version}/net/http/transport_security_state_static.json";
-    hash = "sha256-dAWXn+MIDXM9ouPIb+bLQqAAvW+pyg+WYXIb/1D93WI=";
+    hash = "sha256-0TIQfK2Ocd8F45sEKiOEPqHrpkj4IG9Cq1ngcOLSSGw=";
   };
 
   dontUnpack = true;
