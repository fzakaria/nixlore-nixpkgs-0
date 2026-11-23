From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: 2.2.0 -> 2.3.0
Date: Mon, 23 Nov 2026 12:27:29 +0000
Message-ID: <592101.patch.cbcf7fe8a933@nixpkgs.nixlore.dev>
In-Reply-To: <592101@nixpkgs.nixlore.dev>
References: <592101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592101/commits/cbcf7fe8a9336d974e7542d80cabe25253196efc
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index 13b7c7f7c2bc..da24f9368c49 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -11,7 +11,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kache";
-  version = "2.2.0";
+  version = "2.3.0";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optional stdenv.hostPlatform.isUnix "shims";
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunobi-ninja";
     repo = "kache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q0B7gnWphc/h4QduBahvZcSL8LfBxNROsoCyp1w+uJY=";
+    hash = "sha256-x/vV8Ydok3D4N5iSErKH4XTVXzLYhXwJbvE80EFSbQ0=";
   };
 
-  cargoHash = "sha256-EPtQ79pC5vrCwZPv/30V38v3TaeQ2KGA1kz/Quasu2k=";
+  cargoHash = "sha256-r15RzzEhLN2K6x6kmhqBj1jJo2I88lHaHdEpQpLdhxM=";
 
   nativeBuildInputs = [ pkg-config ];
 
