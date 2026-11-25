From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzz: 14.5.1 -> 15.2.0
Date: Wed, 25 Nov 2026 13:49:53 +0000
Message-ID: <593073.patch.70f54b64533b@nixpkgs.nixlore.dev>
In-Reply-To: <593073@nixpkgs.nixlore.dev>
References: <593073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593073/commits/70f54b64533b068739920271c35c91d822394cc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harfbuzz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index 6cf181365a8e..aee369de2d29 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -38,11 +38,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "harfbuzz${lib.optionalString withIcu "-icu"}";
-  version = "14.5.1";
+  version = "15.2.0";
 
   src = fetchurl {
     url = "https://github.com/harfbuzz/harfbuzz/releases/download/${finalAttrs.version}/harfbuzz-${finalAttrs.version}.tar.xz";
-    hash = "sha256-fi+k6MfJjo2BQGcfV3JUKvqqaszPvXRlBohrbYX3+NY=";
+    hash = "sha256-4uxJCQdEODzb59+AjBztqvugape+jcQhH+VGulhfEss=";
   };
 
   # This test fails reliably when executed through mesonCheckPhase but passes with
