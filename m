From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-summon-provider: 1.15.16 -> 1.15.17
Date: Tue, 16 Sep 2025 00:07:31 +0000
Message-ID: <443292.patch.9d792b0c11ae@nixpkgs.nixlore.dev>
In-Reply-To: <443292@nixpkgs.nixlore.dev>
References: <443292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443292/commits/9d792b0c11ae0754b36c4322b58d335c10b67d1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/summon.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/gopass/summon.nix b/pkgs/tools/security/gopass/summon.nix
index 8af6a90fe964..914ba39a9955 100644
--- a/pkgs/tools/security/gopass/summon.nix
+++ b/pkgs/tools/security/gopass/summon.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "gopass-summon-provider";
-  version = "1.15.16";
+  version = "1.15.17";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-summon-provider";
     rev = "v${version}";
-    hash = "sha256-ULt4sQwK7SbXXDafVQ/coEf6+tzqO6Cy6YKJIMl0Vzc=";
+    hash = "sha256-LQ/2mTeRiUi1Vbu1+JLIUrLrmVlBfphksQEPbNvIFuY=";
   };
 
-  vendorHash = "sha256-FE4ZZjXOWx4swj5FMNN7keZjK2BHkGF0deegbZaBak0=";
+  vendorHash = "sha256-Bt0nvMYP5tyEdEAysYVapGGtPgHr/yNNGxzqY+i6MTY=";
 
   subPackages = [ "." ];
 
