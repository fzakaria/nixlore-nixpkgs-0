From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgschema: 1.12.4 -> 1.12.5
Date: Wed, 16 Sep 2026 16:42:04 +0000
Message-ID: <563961.patch.d2a95b6aa7d3@nixpkgs.nixlore.dev>
In-Reply-To: <563961@nixpkgs.nixlore.dev>
References: <563961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563961/commits/d2a95b6aa7d3d7fdbf2c7b5a8cbf6d218e047a8a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e776a87afd2eafca89a770145c4c838e292b7d3c)
---
 pkgs/by-name/pg/pgschema/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
index 4ece50ce711a..385ed6419dce 100644
--- a/pkgs/by-name/pg/pgschema/package.nix
+++ b/pkgs/by-name/pg/pgschema/package.nix
@@ -10,19 +10,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgschema";
-  version = "1.12.4";
+  version = "1.12.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgplex";
     repo = "pgschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xURQHIkvEWaYko9RvEhYl1TPqc5ABx9WTMVKuWYGfwE=";
+    hash = "sha256-mT/cdpWPUb6znNRQ3QSl/8U+ZmNcYvidCZTsbIMnn0Y=";
   };
 
   # Adapted from $src/nix/pgschema.nix
   proxyVendor = true;
-  vendorHash = "sha256-3nV7AEsWyEvIbxHetoEsA8PPXJ6ENvU/sz7Wn5aysss=";
+  vendorHash = "sha256-tHz0R2NWxoecWKML8Q71Z0LZDM9DHH+bTHO3K+ekNG8=";
 
   env.CGO_ENABLED = "0";
   ldflags = [
