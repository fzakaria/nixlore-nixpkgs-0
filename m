From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openapv: 0.2.1.3 -> 1.1.2.0
Date: Wed, 07 Oct 2026 17:41:03 +0000
Message-ID: <571443.patch.416cfd381145@nixpkgs.nixlore.dev>
In-Reply-To: <571443@nixpkgs.nixlore.dev>
References: <571443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571443/commits/416cfd3811459b80fe8d0f27f2fb238f4a1f0013
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AcademySoftwareFoundation/openapv/releases/tag/v0.3.0.0
https://github.com/AcademySoftwareFoundation/openapv/releases/tag/v1.1.1.0
https://github.com/AcademySoftwareFoundation/openapv/releases/tag/v1.1.2.0

No breaking changes, this simply adds a new API type, called API 1. API
0, from the 0.x releases, has not been removed and is instead frozen.
This means this is fine to backport.
---
 pkgs/by-name/op/openapv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix
index 949b98b7dbac..31d2c44aa375 100644
--- a/pkgs/by-name/op/openapv/package.nix
+++ b/pkgs/by-name/op/openapv/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openapv";
-  version = "0.2.1.3";
+  version = "1.1.2.0";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openapv";
-    tag = "v${finalAttrs.version}-fix"; # Remove the `-fix` suffix after the next version
-    hash = "sha256-lc/x2dWh6T8c63siHB32ka+SPVYTTyaO4YrQ12EbGqw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zDz/JQrgsKT8bfRp3tWdaTurpilUsCZwFjFdA7k4PY8=";
   };
 
   postPatch = ''
