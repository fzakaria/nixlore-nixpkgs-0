From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hayabusa: correct license
Date: Wed, 27 Aug 2025 06:53:49 +0000
Message-ID: <437419.patch.cf2425f5f23d@nixpkgs.nixlore.dev>
In-Reply-To: <437419@nixpkgs.nixlore.dev>
References: <437419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437419/commits/cf2425f5f23dd77f9b2979acc518421356303d3f
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayabusa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hayabusa/package.nix b/pkgs/by-name/ha/hayabusa/package.nix
index adb90bcb7062..f4fe76e84a9e 100644
--- a/pkgs/by-name/ha/hayabusa/package.nix
+++ b/pkgs/by-name/ha/hayabusa/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage {
   meta = {
     description = "Swift rust fetch program";
     homepage = "https://github.com/notarin/hayabusa";
-    license = lib.licenses.cc-by-nc-nd-40;
+    license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ Notarin ];
     mainProgram = "hayabusa";
     platforms = lib.platforms.linux;
