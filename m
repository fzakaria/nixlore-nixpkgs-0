From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: 2.3.0 -> 2.3.1
Date: Wed, 25 Nov 2026 11:18:52 +0000
Message-ID: <592994.patch.afd993bc8396@nixpkgs.nixlore.dev>
In-Reply-To: <592994@nixpkgs.nixlore.dev>
References: <592994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592994/commits/afd993bc8396ec1deb25007dfa3fb508f79da998
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index da24f9368c49..a47e83933afb 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -11,7 +11,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kache";
-  version = "2.3.0";
+  version = "2.3.1";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optional stdenv.hostPlatform.isUnix "shims";
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunobi-ninja";
     repo = "kache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x/vV8Ydok3D4N5iSErKH4XTVXzLYhXwJbvE80EFSbQ0=";
+    hash = "sha256-FhL0mkeFJQw0dWYZK04tXJfEqMuiPMaOi2RIJcqKd7A=";
   };
 
-  cargoHash = "sha256-r15RzzEhLN2K6x6kmhqBj1jJo2I88lHaHdEpQpLdhxM=";
+  cargoHash = "sha256-6A4fjx8kn3wsRuCKcWDTiS9Xg6R7Ktua8QYn7AwaCqc=";
 
   nativeBuildInputs = [ pkg-config ];
 
