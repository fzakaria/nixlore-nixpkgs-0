From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallutils: 5.14.5 -> 5.14.6
Date: Thu, 10 Dec 2026 04:29:33 +0000
Message-ID: <600150.patch.bb153d5b822b@nixpkgs.nixlore.dev>
In-Reply-To: <600150@nixpkgs.nixlore.dev>
References: <600150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600150/commits/bb153d5b822b6fd530bc0e6a20974da437b68344
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wallutils/package.nix b/pkgs/by-name/wa/wallutils/package.nix
index 2cfe3acd6ff3..9b4a67e10890 100644
--- a/pkgs/by-name/wa/wallutils/package.nix
+++ b/pkgs/by-name/wa/wallutils/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "wallutils";
-  version = "5.14.5";
+  version = "5.14.6";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "wallutils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f8Truo75qYR8shs8hcD2JRLsJtEc7qsn+rPs8yu8Tlk=";
+    hash = "sha256-EP4JjIZgm3jzqULXg4NViN5IoHlNiHc5G/6Tw3H44B8=";
   };
 
   vendorHash = null;
