From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] kiln: fix homepage
Date: Sat, 26 Sep 2026 10:22:26 +0000
Message-ID: <567134.patch.9bc04e053c8d@nixpkgs.nixlore.dev>
In-Reply-To: <567134@nixpkgs.nixlore.dev>
References: <567134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567134/commits/9bc04e053c8d85cb1a5c127d163f24f2fc483921
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiln/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kiln/package.nix b/pkgs/by-name/ki/kiln/package.nix
index 2a0550b87de7..3b004a9695d0 100644
--- a/pkgs/by-name/ki/kiln/package.nix
+++ b/pkgs/by-name/ki/kiln/package.nix
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Simple static site generator for Gemini";
-    homepage = "https://kiln.adnano.co/";
+    homepage = "https://git.sr.ht/~adnano/kiln";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sikmir ];
     mainProgram = "kiln";
