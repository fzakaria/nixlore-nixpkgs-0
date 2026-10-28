From: "Dennis Stengele" <dennis@stengele.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bookorbit: Add new pnpm workspace
Date: Wed, 28 Oct 2026 12:28:42 +0000
Message-ID: <580033.patch.e6f7b2990b04@nixpkgs.nixlore.dev>
In-Reply-To: <580033@nixpkgs.nixlore.dev>
References: <580033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580033/commits/e6f7b2990b041227b2038fdebd7de75f53c90d9f
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bookorbit/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index 23bf1ed40fe4..d038c678845d 100644
--- a/pkgs/by-name/bo/bookorbit/package.nix
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmWorkspaces = [
     "client..."
     "server..."
+    "@bookorbit/read-aloud-worker"
   ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -41,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-Uc/4Rj1mL7ZKx3gejtgyEO3uHe4ylU+sZwgGj1qkZvs=";
+    hash = "sha256-+xgLRlqOxSCGvEjGT+x6iu+C7n8wrJf7mIc3TqV1iTM=";
   };
 
   nativeBuildInputs = [
