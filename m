From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vencord: 1.15.17 -> 1.15.20
Date: Fri, 27 Nov 2026 16:50:46 +0000
Message-ID: <594260.patch.f54d64f0a017@nixpkgs.nixlore.dev>
In-Reply-To: <594260@nixpkgs.nixlore.dev>
References: <594260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594260/commits/f54d64f0a0177ffcc2bceceacb7ddb82ab4ee3dd
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vencord/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 4c7239645b0c..3c94f4d07253 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
-  version = "1.15.17";
+  version = "1.15.20";
 
   src = fetchFromGitHub {
     owner = "Vendicated";
     repo = "Vencord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+dN4wAFNmYVDiEe0QStqrFBRFHBBRkApqbmhuvsLZZM=";
+    hash = "sha256-zvXwcq08Sjf0GoG+1/s+Pmn+hF41ZkP5wFjdFaCIa6w=";
   };
 
   pnpmDeps = fetchPnpmDeps {
