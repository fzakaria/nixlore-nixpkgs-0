From: "Joe Ardent" <code@ardent.nebcorp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jocalsend: 1.618033988 -> 1.6180339887
Date: Mon, 03 Aug 2026 17:57:01 +0000
Message-ID: <548887.patch.f91f282daaef@nixpkgs.nixlore.dev>
In-Reply-To: <548887@nixpkgs.nixlore.dev>
References: <548887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548887/commits/f91f282daaef2064e8ac277aac3c269fbec601d6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 95e604f6d101d0862e4f0ab7ebbf10f33886586c)
---
 pkgs/by-name/jo/jocalsend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/jocalsend/package.nix b/pkgs/by-name/jo/jocalsend/package.nix
index ad86d22c6a19..bd997fa55d89 100644
--- a/pkgs/by-name/jo/jocalsend/package.nix
+++ b/pkgs/by-name/jo/jocalsend/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jocalsend";
-  version = "1.618033988";
+  version = "1.6180339887";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nebkor";
     repo = "joecalsend";
     tag = finalAttrs.version;
-    hash = "sha256-nzsvVC1e8ENh0bpQwiogGew823NNmSNXN+VZZHfVFIY=";
+    hash = "sha256-sOgFOAJXX5mugjMfTICNrJHc/DRD5zdZsg/K4cbRjlQ=";
   };
 
-  cargoHash = "sha256-5V/a6rj08Ucu6S+SBukYQktWLVnnbXeoGan1oYTozHc=";
+  cargoHash = "sha256-UEzyy6SQ3ntJHeXivd6e8Xvr4aTdpfYrFMWqLjoBrJc=";
 
   nativeBuildInputs = [
     pkg-config
