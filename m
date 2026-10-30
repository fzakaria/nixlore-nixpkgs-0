From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotagents: 3.3.0 -> 3.4.0
Date: Fri, 30 Oct 2026 11:06:04 +0000
Message-ID: <580923.patch.9fce1286d60e@nixpkgs.nixlore.dev>
In-Reply-To: <580923@nixpkgs.nixlore.dev>
References: <580923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580923/commits/9fce1286d60ed4f365ef9825f06c9772f3885058
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotagents/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dotagents/package.nix b/pkgs/by-name/do/dotagents/package.nix
index 28b4b0b727b0..b8f34e86ab96 100644
--- a/pkgs/by-name/do/dotagents/package.nix
+++ b/pkgs/by-name/do/dotagents/package.nix
@@ -14,13 +14,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dotagents";
-  version = "3.3.0";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "dotagents";
     tag = finalAttrs.version;
-    hash = "sha256-EnVCH0tKCUEcKu+CvkOgc3y9QM0k3rPeJbJ6qcfXVhI=";
+    hash = "sha256-WJI6DMJarhlg1SdEGrxnuqV5YXUUvGtOnqRT6j9hSwE=";
   };
 
   strictDeps = true;
@@ -36,7 +36,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-eDumJk2N7z5tvfvAkOWFUr1zZhaBQbA+yGtBf3OEKXg=";
+    hash = "sha256-/74jSkTm965aKcZ/p25Bs26KaJmZCSZAUQ43dFYWZmg=";
   };
 
   nativeBuildInputs = [
