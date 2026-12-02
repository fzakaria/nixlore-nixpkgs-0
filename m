From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moor: 2.19.7 -> 2.19.9
Date: Wed, 02 Dec 2026 09:00:15 +0000
Message-ID: <596508.patch.7ca52804ef13@nixpkgs.nixlore.dev>
In-Reply-To: <596508@nixpkgs.nixlore.dev>
References: <596508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596508/commits/7ca52804ef13d6ab2248ae98a703c98ba98479e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
index 1cba2c7ec55f..c350cd8a20e3 100644
--- a/pkgs/by-name/mo/moor/package.nix
+++ b/pkgs/by-name/mo/moor/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "moor";
-  version = "2.19.7";
+  version = "2.19.9";
 
   src = fetchFromGitHub {
     owner = "walles";
     repo = "moor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eROOps/mQp/8epjLUWF1pZPKi0gtgQBWyuo+3SE7SJE=";
+    hash = "sha256-xZ6DcKtA5J+Pckc19aTkb4HFmjw/Lw2c9xADcmHFlJ4=";
   };
 
-  vendorHash = "sha256-QOReO/s3DXtieeMhNWyJTPGZNVh+mEki7H91qezRtQ8=";
+  vendorHash = "sha256-T+tkyhe3H84alPCcbtJ4h3CyyeDCaZCCOvPHkGgV8ds=";
 
   nativeBuildInputs = [ installShellFiles ];
 
