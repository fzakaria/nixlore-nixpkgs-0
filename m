From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breseq: 0.39.0 -> 0.40.2
Date: Sat, 11 Jul 2026 01:16:13 +0000
Message-ID: <540570.patch.840863246fb7@nixpkgs.nixlore.dev>
In-Reply-To: <540570@nixpkgs.nixlore.dev>
References: <540570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540570/commits/840863246fb758cb8f1cbcd5fc4735d4860885af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breseq/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
index 589c5ddeed20..b9f196ea84e9 100644
--- a/pkgs/by-name/br/breseq/package.nix
+++ b/pkgs/by-name/br/breseq/package.nix
@@ -6,6 +6,7 @@
   nix-update-script,
   libz,
   libtool,
+  bash,
   perl,
   R,
   bowtie2,
@@ -18,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "breseq";
-  version = "0.39.0";
+  version = "0.40.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -27,10 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "barricklab";
     repo = "breseq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DsDX2oGn7Ex50Wnp1phJjCziCzZIeeZOHriUGJbejsk=";
+    hash = "sha256-txZiyXyhMYXWO5RGrIkqgCS7Dmh34wogKXIfrE3fmms=";
   };
 
   buildInputs = [
+    bash
     perl
     libz
     libtool
