From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallutils: 5.14.4 -> 5.14.5
Date: Fri, 06 Nov 2026 04:03:34 +0000
Message-ID: <583857.patch.88c3ffecdc76@nixpkgs.nixlore.dev>
In-Reply-To: <583857@nixpkgs.nixlore.dev>
References: <583857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583857/commits/88c3ffecdc767e8a011e1013c0e0d211a7bb61cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wallutils/package.nix b/pkgs/by-name/wa/wallutils/package.nix
index 679e33ed821b..2cfe3acd6ff3 100644
--- a/pkgs/by-name/wa/wallutils/package.nix
+++ b/pkgs/by-name/wa/wallutils/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "wallutils";
-  version = "5.14.4";
+  version = "5.14.5";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "wallutils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LkS/rFoD3eb3UhOzJTO2hnuB2WFZNhQxExNnBObTMko=";
+    hash = "sha256-f8Truo75qYR8shs8hcD2JRLsJtEc7qsn+rPs8yu8Tlk=";
   };
 
   vendorHash = null;
