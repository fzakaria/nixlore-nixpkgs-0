From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swagger-codegen: add anthonyroussel to maintainers
Date: Thu, 12 Mar 2026 20:53:53 +0000
Message-ID: <499370.patch.1116293aab16@nixpkgs.nixlore.dev>
In-Reply-To: <499370@nixpkgs.nixlore.dev>
References: <499370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499370/commits/1116293aab16f75e3e2d343e2a9e88161135dccc
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swagger-codegen/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swagger-codegen/package.nix b/pkgs/by-name/sw/swagger-codegen/package.nix
index 2a02e8512b75..933ecfbc546d 100644
--- a/pkgs/by-name/sw/swagger-codegen/package.nix
+++ b/pkgs/by-name/sw/swagger-codegen/package.nix
@@ -55,7 +55,10 @@ maven.buildMavenPackage rec {
       binaryBytecode
     ];
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.jraygauthier ];
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      jraygauthier
+    ];
     mainProgram = "swagger-codegen";
   };
 }
