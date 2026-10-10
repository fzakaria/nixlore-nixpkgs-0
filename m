From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt: sha256 -> hash for fetchFromGitea
Date: Sat, 10 Oct 2026 16:19:20 +0000
Message-ID: <572535.patch.b73818f50c59@nixpkgs.nixlore.dev>
In-Reply-To: <572535@nixpkgs.nixlore.dev>
References: <572535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572535/commits/b73818f50c59a844ce23cb952da3a92966ccb0be
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: nixos/nixpkgs#325892
---
 pkgs/by-name/fi/fileshare/package.nix | 2 +-
 pkgs/by-name/ju/justify/package.nix   | 2 +-
 pkgs/by-name/le/lenpaste/package.nix  | 2 +-
 pkgs/by-name/pi/pict-rs/package.nix   | 2 +-
 pkgs/by-name/te/tea/package.nix       | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/fileshare/package.nix b/pkgs/by-name/fi/fileshare/package.nix
index d100bd763575..1fc0808156f9 100644
--- a/pkgs/by-name/fi/fileshare/package.nix
+++ b/pkgs/by-name/fi/fileshare/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Public";
     repo = "fileshare";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-00MxPivZngQ2I7Hopz2MipJFnbvSZU0HF2wZucmEWQ4=";
+    hash = "sha256-00MxPivZngQ2I7Hopz2MipJFnbvSZU0HF2wZucmEWQ4=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/ju/justify/package.nix b/pkgs/by-name/ju/justify/package.nix
index 1816dcc92f8b..e17d41c155d5 100644
--- a/pkgs/by-name/ju/justify/package.nix
+++ b/pkgs/by-name/ju/justify/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     owner = "jns";
     repo = "justify";
     rev = "0d397c20ed921c8e091bf18e548d174e15810e62";
-    sha256 = "sha256-406OhJt2Ila/LIhfqJXhbFqFxJJiRyMVI4/VK8Y43kc=";
+    hash = "sha256-406OhJt2Ila/LIhfqJXhbFqFxJJiRyMVI4/VK8Y43kc=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/le/lenpaste/package.nix b/pkgs/by-name/le/lenpaste/package.nix
index 4ef83af12963..71584d7e5171 100644
--- a/pkgs/by-name/le/lenpaste/package.nix
+++ b/pkgs/by-name/le/lenpaste/package.nix
@@ -13,7 +13,7 @@ buildGoModule (finalAttrs: {
     owner = "root";
     repo = "lenpaste";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-d+FjfEbInlxUllWIoVLwQRdRWjxBLTpNHYn+oYU3fBc=";
+    hash = "sha256-d+FjfEbInlxUllWIoVLwQRdRWjxBLTpNHYn+oYU3fBc=";
   };
 
   vendorHash = "sha256-PL0dysBn1+1BpZWFW/EUFJtqkabt+XN00YkAz8Yf2LQ=";
diff --git a/pkgs/by-name/pi/pict-rs/package.nix b/pkgs/by-name/pi/pict-rs/package.nix
index 5bdf1e096728..2506fdcb373e 100644
--- a/pkgs/by-name/pi/pict-rs/package.nix
+++ b/pkgs/by-name/pi/pict-rs/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "asonix";
     repo = "pict-rs";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jKUDrYBGaWyumnlzMyj+oC41rx8kVnkkUxixSCwFp3Y=";
+    hash = "sha256-jKUDrYBGaWyumnlzMyj+oC41rx8kVnkkUxixSCwFp3Y=";
   };
 
   cargoHash = "sha256-W4Bj+juON8mPyXDHgFpTBBFOvQlmYIKihXHBHwelah4=";
diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
index ed5e1297e728..a8fe85f314ec 100644
--- a/pkgs/by-name/te/tea/package.nix
+++ b/pkgs/by-name/te/tea/package.nix
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     owner = "gitea";
     repo = "tea";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-wAs0L3UOwsyElrQ9n5BKV8rDZHzj42xL11HT1CFre8k=";
+    hash = "sha256-wAs0L3UOwsyElrQ9n5BKV8rDZHzj42xL11HT1CFre8k=";
   };
 
   vendorHash = "sha256-QzJai1AmdXz5pYg1SEEFOetWJkkUhDZoQbJkhkz8UD4=";
