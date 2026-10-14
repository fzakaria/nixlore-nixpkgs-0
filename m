From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-abrmd: fix meta.homepage, add meta.changelog
Date: Wed, 14 Oct 2026 03:49:43 +0000
Message-ID: <573870.patch.48a2d3b7c0b7@nixpkgs.nixlore.dev>
In-Reply-To: <573870@nixpkgs.nixlore.dev>
References: <573870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573870/commits/48a2d3b7c0b78ca3f4003f7e0828331cfd1f8d49
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm2-abrmd/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tp/tpm2-abrmd/package.nix b/pkgs/by-name/tp/tpm2-abrmd/package.nix
index c869fae1bea9..9ef7e335b0e9 100644
--- a/pkgs/by-name/tp/tpm2-abrmd/package.nix
+++ b/pkgs/by-name/tp/tpm2-abrmd/package.nix
@@ -62,7 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "TPM2 resource manager, accessible via D-Bus";
     mainProgram = "tpm2-abrmd";
-    homepage = "https://github.com/tpm2-software/tpm2-tools";
+    homepage = "https://github.com/tpm2-software/tpm2-abrmd";
+    changelog = "https://github.com/tpm2-software/tpm2-abrmd/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
