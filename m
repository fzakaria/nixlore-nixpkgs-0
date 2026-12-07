From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmp2-abrmd: Fix hash after upstream re-tagging
Date: Mon, 07 Dec 2026 05:16:37 +0000
Message-ID: <598609.patch.fc15deec9c5b@nixpkgs.nixlore.dev>
In-Reply-To: <598609@nixpkgs.nixlore.dev>
References: <598609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598609/commits/fc15deec9c5b3d08d3222d0d97540349d01bdf42
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream retagged 3.1.0 from d2aa554c812341e76f396f591e020e62cd947f7f
to 4e8ca0945d8674fbf306b53326010c0ef21b93da.
---
 pkgs/by-name/tp/tpm2-abrmd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tp/tpm2-abrmd/package.nix b/pkgs/by-name/tp/tpm2-abrmd/package.nix
index eadc42f9e475..a5d1d85db31a 100644
--- a/pkgs/by-name/tp/tpm2-abrmd/package.nix
+++ b/pkgs/by-name/tp/tpm2-abrmd/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tpm2-software";
     repo = "tpm2-abrmd";
     rev = finalAttrs.version;
-    sha256 = "sha256-o58emkp6jiOLZSqtz+C2l7F+EaZ3sa2/i8aDzBAxxiI=";
+    sha256 = "sha256-/7gLk6TNDCrytX9s8W8iWi4RweMOL/oEA3JHu0JhKQs=";
   };
 
   nativeBuildInputs = [
