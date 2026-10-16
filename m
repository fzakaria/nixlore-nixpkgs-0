From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fn-cli: 0.6.70 -> 0.6.74
Date: Fri, 16 Oct 2026 20:57:52 +0000
Message-ID: <574981.patch.3ad296a0d203@nixpkgs.nixlore.dev>
In-Reply-To: <574981@nixpkgs.nixlore.dev>
References: <574981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574981/commits/3ad296a0d2031d53c1e7cc5e26c90ef4d9b5b89c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fn-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fn/fn-cli/package.nix b/pkgs/by-name/fn/fn-cli/package.nix
index 324068e9d01b..bf5a5347acb1 100644
--- a/pkgs/by-name/fn/fn-cli/package.nix
+++ b/pkgs/by-name/fn/fn-cli/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fn";
-  version = "0.6.70";
+  version = "0.6.74";
 
   src = fetchFromGitHub {
     owner = "fnproject";
     repo = "cli";
     rev = finalAttrs.version;
-    hash = "sha256-ClN5k1+Ja4ptY95atEe4ihFkarhw4rItllbpsT0QIkI=";
+    hash = "sha256-OiY1BKELIqi2p+LpFnXGHLNBxyZm7saGqHKIdhbKHuc=";
   };
 
   vendorHash = null;
