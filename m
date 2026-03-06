From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] prek: Use less subjective quote for description
Date: Fri, 06 Mar 2026 07:47:41 +0000
Message-ID: <497124.patch.01233e7ba74c@nixpkgs.nixlore.dev>
In-Reply-To: <497124@nixpkgs.nixlore.dev>
References: <497124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497124/commits/01233e7ba74ce5f61c82dd84cc10180ed5ba0073
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prek/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index 66b5cf72aebd..38281780af21 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/j178/prek";
-    description = "Better `pre-commit`, re-engineered in Rust ";
+    description = "Reimagined version of pre-commit, built in Rust";
     mainProgram = "prek";
     changelog = "https://github.com/j178/prek/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = [ lib.licenses.mit ];
