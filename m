From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chameleos: 0.1.2 -> 0.2.0
Date: Wed, 02 Sep 2026 00:39:33 +0000
Message-ID: <558954.patch.af80b09eb18e@nixpkgs.nixlore.dev>
In-Reply-To: <558954@nixpkgs.nixlore.dev>
References: <558954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558954/commits/af80b09eb18eddd303d4b75eaac0ba66817e5033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chameleos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chameleos/package.nix b/pkgs/by-name/ch/chameleos/package.nix
index d22b623afff9..e15d48b78e63 100644
--- a/pkgs/by-name/ch/chameleos/package.nix
+++ b/pkgs/by-name/ch/chameleos/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chameleos";
-  version = "0.1.2";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "Treeniks";
     repo = "chameleos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zCAYEtDYJm9A+HC9M2XLtz47q+6dcBOVPgh4lmp4z/k=";
+    hash = "sha256-jF4szo4+f7K+luhHVw4DQYte7E9S3A4qfnEzhN9uYyM=";
   };
 
-  cargoHash = "sha256-zBEu/T17W7dwz8jxnXm2NsHaVZo1wDFSW75yiYfRIoY=";
+  cargoHash = "sha256-6LPu5Lvr9Gieu1l78RtsKr4WzxuPQEE3DPnR+01Luew=";
 
   postPatch = ''
     substituteInPlace build.rs --replace-fail '"git"' '"echo"'
