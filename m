From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] tpmmanager: fix homepage
Date: Fri, 25 Sep 2026 22:33:59 +0000
Message-ID: <566989.patch.d3b15d5d76b3@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/d3b15d5d76b3300e509991fa9baf698404cc5168
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpmmanager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tp/tpmmanager/package.nix b/pkgs/by-name/tp/tpmmanager/package.nix
index 7d56d5e7b622..ab16b085f0d9 100644
--- a/pkgs/by-name/tp/tpmmanager/package.nix
+++ b/pkgs/by-name/tp/tpmmanager/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://projects.sirrix.com/trac/tpmmanager";
+    homepage = "https://github.com/Rohde-Schwarz/TPMManager";
     description = "Tool for managing the TPM";
     mainProgram = "tpmmanager";
     license = lib.licenses.gpl2;
