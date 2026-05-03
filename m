From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] pmd: follow changelog URL redirection
Date: Sun, 03 May 2026 09:51:03 +0000
Message-ID: <516067.patch.dc3f06c2779e@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/dc3f06c2779ece5a1ee505eafc5a48be5d9b104b
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pm/pmd/package.nix b/pkgs/by-name/pm/pmd/package.nix
index d7a1be5c435a..f0752db8c885 100644
--- a/pkgs/by-name/pm/pmd/package.nix
+++ b/pkgs/by-name/pm/pmd/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Extensible cross-language static code analyzer";
     homepage = "https://pmd.github.io/";
-    changelog = "https://pmd.github.io/pmd-${finalAttrs.version}/pmd_release_notes.html";
+    changelog = "https://docs.pmd-code.org/pmd-doc-${finalAttrs.version}/pmd_release_notes.html";
     platforms = lib.platforms.unix;
     license = with lib.licenses; [
       bsdOriginal
