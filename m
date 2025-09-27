From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-summon-provider: 1.15.17 -> 1.15.18
Date: Sat, 27 Sep 2025 04:27:27 +0000
Message-ID: <446538.patch.27b87ebe4ac6@nixpkgs.nixlore.dev>
In-Reply-To: <446538@nixpkgs.nixlore.dev>
References: <446538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446538/commits/27b87ebe4ac6ad083ec93cc9824f9492edc8a52f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/summon.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/gopass/summon.nix b/pkgs/tools/security/gopass/summon.nix
index 914ba39a9955..00e36ee978f2 100644
--- a/pkgs/tools/security/gopass/summon.nix
+++ b/pkgs/tools/security/gopass/summon.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "gopass-summon-provider";
-  version = "1.15.17";
+  version = "1.15.18";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-summon-provider";
     rev = "v${version}";
-    hash = "sha256-LQ/2mTeRiUi1Vbu1+JLIUrLrmVlBfphksQEPbNvIFuY=";
+    hash = "sha256-tpOWOFET2Uub1xLU1Ex3tawY23B9atb9vHyMQg3YR5M=";
   };
 
-  vendorHash = "sha256-Bt0nvMYP5tyEdEAysYVapGGtPgHr/yNNGxzqY+i6MTY=";
+  vendorHash = "sha256-THzegtJmOOY/DtGSKFNT7VM2J1WeH02BjURMzjLPjTQ=";
 
   subPackages = [ "." ];
 
