From: "Kiran Rubin" <xor@vavakado.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zef: 1.1.3 -> 1.1.4
Date: Sat, 14 Nov 2026 12:50:01 +0000
Message-ID: <588154.patch.66b887f53f78@nixpkgs.nixlore.dev>
In-Reply-To: <588154@nixpkgs.nixlore.dev>
References: <588154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588154/commits/66b887f53f78080c7870f5022b4747f7dac4695c
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zef/package.nix b/pkgs/by-name/ze/zef/package.nix
index e2a326d753b8..45b9c257a053 100644
--- a/pkgs/by-name/ze/zef/package.nix
+++ b/pkgs/by-name/ze/zef/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zef";
-  version = "1.1.3";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "ugexe";
     repo = "zef";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RJvSqK3RdIJaeyZ6463pSQjoh96ZBszAuJASnUGduuY=";
+    hash = "sha256-pRPYpp3ulxD+lVs6mHjI30zYr1VyBCAEHbsPgFNySr4=";
   };
 
   nativeBuildInputs = [
