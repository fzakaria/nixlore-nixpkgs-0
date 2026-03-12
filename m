From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] swagger-codegen3: add anthonyroussel to maintainers
Date: Thu, 12 Mar 2026 21:18:29 +0000
Message-ID: <499376.patch.d7d7376e7578@nixpkgs.nixlore.dev>
In-Reply-To: <499376@nixpkgs.nixlore.dev>
References: <499376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499376/commits/d7d7376e75783d87f03f15367c2d1f1ef3cb3b24
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swagger-codegen3/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swagger-codegen3/package.nix b/pkgs/by-name/sw/swagger-codegen3/package.nix
index e14bc9c53904..f85c80833771 100644
--- a/pkgs/by-name/sw/swagger-codegen3/package.nix
+++ b/pkgs/by-name/sw/swagger-codegen3/package.nix
@@ -53,7 +53,10 @@ maven.buildMavenPackage rec {
       binaryBytecode
     ];
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers._1000101 ];
+    maintainers = with lib.maintainers; [
+      _1000101
+      anthonyroussel
+    ];
     mainProgram = "swagger-codegen3";
     platforms = lib.platforms.all;
   };
