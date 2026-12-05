From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgschema: 1.14.1 -> 1.15.0
Date: Sat, 05 Dec 2026 15:16:49 +0000
Message-ID: <597969.patch.b1170e5b65b7@nixpkgs.nixlore.dev>
In-Reply-To: <597969@nixpkgs.nixlore.dev>
References: <597969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597969/commits/b1170e5b65b7a17fcacfb2b3a7b7847a8f2e83f1
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pgplex/pgschema/compare/v1.14.1...v1.15.0

Changelog: https://github.com/pgplex/pgschema/releases/tag/v1.15.0
(cherry picked from commit eb06e524f6b759546708c23635ae75e9b745c836)
---
 pkgs/by-name/pg/pgschema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
index 3cb3fa1842eb..a7c5b80a84f4 100644
--- a/pkgs/by-name/pg/pgschema/package.nix
+++ b/pkgs/by-name/pg/pgschema/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgschema";
-  version = "1.14.1";
+  version = "1.15.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgplex";
     repo = "pgschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-shpZ13DHHqJkpLcj1+ME5FluLKEN1TnPNRxP4Mpe1lI=";
+    hash = "sha256-d6mGUv3Ih69VDZ3O5M/UDEDAdgaR0t7l1BPBefEiQMs=";
   };
 
   # Adapted from $src/nix/pgschema.nix
