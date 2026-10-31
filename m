From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgschema: 1.13.3 -> 1.13.4
Date: Sat, 31 Oct 2026 18:54:19 +0000
Message-ID: <581496.patch.b66f50509b59@nixpkgs.nixlore.dev>
In-Reply-To: <581496@nixpkgs.nixlore.dev>
References: <581496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581496/commits/b66f50509b5935aced9335bb3eb86d67dc789a2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgschema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
index e807e2bae7ea..39ac04d067d9 100644
--- a/pkgs/by-name/pg/pgschema/package.nix
+++ b/pkgs/by-name/pg/pgschema/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgschema";
-  version = "1.13.3";
+  version = "1.13.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgplex";
     repo = "pgschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-trc5qitebe0RNQi9VcWxdLzFsGnt+9KZbcxz7ZMxtzY=";
+    hash = "sha256-yi/Jusn32IdXQ4JWgp70FRKJt4a6LWySHF1ZTWnL68o=";
   };
 
   # Adapted from $src/nix/pgschema.nix
