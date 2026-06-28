From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] okolors: meta: more precise license
Date: Sun, 28 Jun 2026 21:33:12 +0000
Message-ID: <536451.patch.fbf07081a292@nixpkgs.nixlore.dev>
In-Reply-To: <536451@nixpkgs.nixlore.dev>
References: <536451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536451/commits/fbf07081a2925eacbb6f7545adcda6c3c6dbdad4
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/okolors/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ok/okolors/package.nix b/pkgs/by-name/ok/okolors/package.nix
index a7021e50cea0..a6b12fe1e817 100644
--- a/pkgs/by-name/ok/okolors/package.nix
+++ b/pkgs/by-name/ok/okolors/package.nix
@@ -27,7 +27,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Generate a color palette from an image using k-means clustering in the Oklab color space";
     homepage = "https://github.com/IanManske/Okolors";
-    license = lib.licenses.mit;
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       sandarukasa
     ];
