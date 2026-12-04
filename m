From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "pgschema: 1.14.1 -> 2.0.0 (#597510)"
Date: Fri, 04 Dec 2026 16:55:01 +0000
Message-ID: <597566.patch.9d15eeb72ea2@nixpkgs.nixlore.dev>
In-Reply-To: <597566@nixpkgs.nixlore.dev>
References: <597566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597566/commits/9d15eeb72ea2318bf14b7541a06f1904315d4152
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d93969aae4fdb231300dbb683016a742ed3542c4, reversing
changes made to 6b6723f37bcc52c55bbf1423594404af72b231d9.
---
 pkgs/by-name/pg/pgschema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
index 666945aadb0b..3cb3fa1842eb 100644
--- a/pkgs/by-name/pg/pgschema/package.nix
+++ b/pkgs/by-name/pg/pgschema/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgschema";
-  version = "2.0.0";
+  version = "1.14.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgplex";
     repo = "pgschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9NSGNBak14UpGlQqYl8hdQaQthxF9GrcIOOeNZ0xkfs=";
+    hash = "sha256-shpZ13DHHqJkpLcj1+ME5FluLKEN1TnPNRxP4Mpe1lI=";
   };
 
   # Adapted from $src/nix/pgschema.nix
