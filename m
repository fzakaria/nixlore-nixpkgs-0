From: "Adriel Velazquez" <AdrielVelazquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oculante: Generated Nix Path Changed
Date: Tue, 24 Mar 2026 03:47:52 +0000
Message-ID: <502921.patch.4e08b0cf5507@nixpkgs.nixlore.dev>
In-Reply-To: <502921@nixpkgs.nixlore.dev>
References: <502921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502921/commits/4e08b0cf550724120bf9bd50ef6c912430cf0c8b
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oculante/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index fd5eb689ce2b..c2a73185c511 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -76,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   patchFlags = [
     "-p1"
-    "--directory=../${finalAttrs.pname}-${finalAttrs.version}-vendor"
+    "--directory=../${finalAttrs.pname}-${finalAttrs.version}-vendor/source-registry-0"
   ];
 
   postInstall = ''
