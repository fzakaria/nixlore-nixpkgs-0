From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] snac2: 2.96 -> 2.97
Date: Sat, 02 May 2026 12:14:55 +0000
Message-ID: <515858.patch.5e5c0e7835fe@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/5e5c0e7835fe99441153add9573c1e8ed9fa6d86
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snac2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snac2/package.nix b/pkgs/by-name/sn/snac2/package.nix
index 96c64c9bd9b1..449b934f3090 100644
--- a/pkgs/by-name/sn/snac2/package.nix
+++ b/pkgs/by-name/sn/snac2/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snac2";
-  version = "2.96";
+  version = "2.97";
 
   src = fetchFromCodeberg {
     owner = "grunfink";
     repo = "snac2";
     tag = finalAttrs.version;
-    hash = "sha256-5yVQhD+uRCnvk9TUvBWvNxjnZ6M4unSOxm2BQ4qpr7E=";
+    hash = "sha256-2MeVTXD8n2hKnp/WE4PFN/kxkV0zHAZunM25xge3fA8=";
   };
 
   buildInputs = [
