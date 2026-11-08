From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apksigner: 35.0.6 -> 37.0.0
Date: Sun, 08 Nov 2026 08:15:21 +0000
Message-ID: <584858.patch.1be55af8c124@nixpkgs.nixlore.dev>
In-Reply-To: <584858@nixpkgs.nixlore.dev>
References: <584858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584858/commits/1be55af8c124c94d76768a738de9e4e8b3c99cb7
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apksigner/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/apksigner/package.nix b/pkgs/by-name/ap/apksigner/package.nix
index 3244ff1a1772..0c78a17e515c 100644
--- a/pkgs/by-name/ap/apksigner/package.nix
+++ b/pkgs/by-name/ap/apksigner/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchgit,
-  jdk_headless,
   jre_minimal,
   gradle_8,
   makeWrapper,
@@ -28,14 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
   # Major version is derived from the API version of the corresponding Android release.
   # Patch version is derived from the release number.
   # For example, Android 15 had releases starting at r24 -> r30 is patch 6.
-  version = "35.0.6";
+  version = "37.0.0";
 
   src = fetchgit {
     # use pname here because the final jar uses this as the filename
     name = "apksigner";
     url = "https://android.googlesource.com/platform/tools/apksig";
-    tag = "android-15.0.0_r30";
-    hash = "sha256-f/PggxvBv8nYUyL9Ukd4YVpunpRWbLL5UYsYhsiDWRE=";
+    tag = "android-17.0.0_r1";
+    hash = "sha256-emRKXg4UsHLUMhHBalhAaLIpzFfT+xydQ4ZnbBNJMT8=";
   };
 
   mitmCache = gradle.fetchDeps {
