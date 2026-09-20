From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] e-imzo: fix homepage
Date: Sun, 20 Sep 2026 03:09:47 +0000
Message-ID: <565116.patch.1d3bcb23ca1d@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/1d3bcb23ca1d0055bb26e14b8e8ba01e87802bd5
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e-/e-imzo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
index e423398390c0..07108498fa86 100644
--- a/pkgs/by-name/e-/e-imzo/package.nix
+++ b/pkgs/by-name/e-/e-imzo/package.nix
@@ -46,7 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "For uzbek state web identity proving & key signing";
     mainProgram = "e-imzo";
     platforms = with lib.platforms; linux ++ darwin;
-    homepage = "https://e-imzo.soliq.uz";
+    homepage = "https://git.oss.uzinfocom.uz/xinux/e-imzo-manager";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     maintainers = with lib.maintainers; [
