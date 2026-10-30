From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: 4.2.0 -> 4.2.1
Date: Fri, 30 Oct 2026 19:26:03 +0000
Message-ID: <581095.patch.7af03cc94bd2@nixpkgs.nixlore.dev>
In-Reply-To: <581095@nixpkgs.nixlore.dev>
References: <581095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581095/commits/7af03cc94bd2ad72a79e0b2aec18267533f1b806
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fafc0a5c287808a34068b3d11066ba3c6a02e1d3)
---
 pkgs/development/libraries/tpm2-tss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 3b5832e3e3cf..4d620fea2c4d 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -31,13 +31,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tpm2-tss";
-  version = "4.2.0";
+  version = "4.2.1";
 
   src = fetchFromGitHub {
     owner = "tpm2-software";
     repo = finalAttrs.pname;
     rev = finalAttrs.version;
-    hash = "sha256-MNrVKoA2sW3wKaQsq27UtakzdKmfirtDCoPWu0EEndw=";
+    hash = "sha256-+vsoANS3dLK+96sD6jFpbUZ8ut1f3U5RYbfWVtxRCzc=";
   };
 
   outputs = [
