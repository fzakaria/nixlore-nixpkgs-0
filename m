From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmscon: 10.0.2 -> 10.0.3
Date: Tue, 01 Sep 2026 11:31:54 +0000
Message-ID: <558765.patch.55a576fc45f6@nixpkgs.nixlore.dev>
In-Reply-To: <558765@nixpkgs.nixlore.dev>
References: <558765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558765/commits/55a576fc45f69dcc25a05951ae72cec1c11b8adc
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmscon/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index 2e78d3f1c692..080dba722166 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -33,13 +33,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kmscon";
-  version = "10.0.2";
+  version = "10.0.3";
 
   src = fetchFromGitHub {
     owner = "kmscon";
     repo = "kmscon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xUqPVI6pX0Chltq4Yt/J2HMv+zQ+IKI6kAbZrkd0wY4=";
+    hash = "sha256-qSxEdgHT8jVLWhx23w+VrT0IvJa8RjbzhCs6rvFBkTM=";
   };
 
   strictDeps = true;
@@ -80,15 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  # remove in next release
-  patches = [
-    (fetchpatch2 {
-      name = "fix-use-after-free-in-seat-remove-video.patch";
-      url = "https://github.com/kmscon/kmscon/commit/eb353401f56c21cc602a738c3edaece30e5639d6.patch?full_index=1";
-      hash = "sha256-NbuRfwBHK7AMlBOrzZYp4bbpOeTTEwh+uYtWBzQo2fs=";
-    })
-  ];
-
   outputs = [
     "out"
     "man"
