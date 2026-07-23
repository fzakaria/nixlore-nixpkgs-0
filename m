From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octopus: 16.3 -> 16.4
Date: Thu, 23 Jul 2026 10:13:15 +0000
Message-ID: <544827.patch.db8e7c02bb83@nixpkgs.nixlore.dev>
In-Reply-To: <544827@nixpkgs.nixlore.dev>
References: <544827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544827/commits/db8e7c02bb83f8cc0220f71abf1950d91cc73a36
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octopus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octopus/package.nix b/pkgs/by-name/oc/octopus/package.nix
index d12eac1d545f..5a8cc28db68b 100644
--- a/pkgs/by-name/oc/octopus/package.nix
+++ b/pkgs/by-name/oc/octopus/package.nix
@@ -31,13 +31,13 @@ assert (blas.isILP64 == arpack.isILP64);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "octopus";
-  version = "16.3";
+  version = "16.4";
 
   src = fetchFromGitLab {
     owner = "octopus-code";
     repo = "octopus";
     tag = finalAttrs.version;
-    hash = "sha256-3DYfgoKznIWY8/HZByzz0MX03QzbivU9B3gDyNMnTQ4=";
+    hash = "sha256-XN9Smpmzu8KQpQ92TSCfK/tKMFpn5yj/B8wTzyF3GK0=";
   };
 
   outputs = [
