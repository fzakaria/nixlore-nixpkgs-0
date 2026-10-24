From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_agate:_3.3.24_=E2=86=92_3.3.25?=
Date: Sat, 24 Oct 2026 09:03:20 +0000
Message-ID: <578218.patch.dc48dd303c86@nixpkgs.nixlore.dev>
In-Reply-To: <578218@nixpkgs.nixlore.dev>
References: <578218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578218/commits/dc48dd303c868c31bc7ac828fb54c3c0608a667a
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/agate/package.nix b/pkgs/by-name/ag/agate/package.nix
index 0b5642cfdba7..fdc28e8dc261 100644
--- a/pkgs/by-name/ag/agate/package.nix
+++ b/pkgs/by-name/ag/agate/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agate";
-  version = "3.3.24";
+  version = "3.3.25";
 
   __darwinAllowLocalNetworking = true;
 
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mbrubeck";
     repo = "agate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/BCX2vozZDpSINE6+s/k8GIwr7mt5Ai+vBIfdIq7clk=";
+    hash = "sha256-6gAurd65EvwCv9GDqUSy6mfAmQK7SXapOVL67YJwYlQ=";
   };
 
-  cargoHash = "sha256-bumh4w8C4qZbvZwTpdwIDYmMvdFs0MCk2VnPxDepFk8=";
+  cargoHash = "sha256-/bX2IhH5mA4J65ZNR+R5GgfXAcCI16jF90IxjxHVi/U=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
