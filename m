From: "Martin Thuemmler" <martin.thuemmler@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octopus: 16.2 -> 16.3
Date: Fri, 10 Apr 2026 12:30:16 +0000
Message-ID: <508594.patch.5e4c5cf9f2c3@nixpkgs.nixlore.dev>
In-Reply-To: <508594@nixpkgs.nixlore.dev>
References: <508594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508594/commits/5e4c5cf9f2c39cf3e8a2f457d74930983858b5c0
X-GitHub-Login: mathunje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octopus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octopus/package.nix b/pkgs/by-name/oc/octopus/package.nix
index e5018530f519..d12eac1d545f 100644
--- a/pkgs/by-name/oc/octopus/package.nix
+++ b/pkgs/by-name/oc/octopus/package.nix
@@ -31,13 +31,13 @@ assert (blas.isILP64 == arpack.isILP64);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "octopus";
-  version = "16.2";
+  version = "16.3";
 
   src = fetchFromGitLab {
     owner = "octopus-code";
     repo = "octopus";
     tag = finalAttrs.version;
-    hash = "sha256-L97igB+bdZ19zpbffHi8DVSJXKtUyDqauUB+l5zzFwQ=";
+    hash = "sha256-3DYfgoKznIWY8/HZByzz0MX03QzbivU9B3gDyNMnTQ4=";
   };
 
   outputs = [
