From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iconic: 2025.9.1 -> 2026.4.1
Date: Mon, 20 Apr 2026 15:28:12 +0000
Message-ID: <511773.patch.00b2826cd959@nixpkgs.nixlore.dev>
In-Reply-To: <511773@nixpkgs.nixlore.dev>
References: <511773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511773/commits/00b2826cd959395eb0d7ae9303934c23884c35bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iconic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/iconic/package.nix b/pkgs/by-name/ic/iconic/package.nix
index 9bf12f4a5bf8..24880712bc54 100644
--- a/pkgs/by-name/ic/iconic/package.nix
+++ b/pkgs/by-name/ic/iconic/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iconic";
-  version = "2025.9.1";
+  version = "2026.4.1";
 
   src = fetchFromGitHub {
     owner = "youpie";
     repo = "Iconic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vjtPVE+n1p5DB+KewhylA9w1kVkpKyDz0WF5Mrd+BBM=";
+    hash = "sha256-iK8YluY2kJ04/YQ3GWvk21b8wKs1GY5TiarhgH7c0ek=";
   };
 
   postPatch = ''
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Ma+ryvDaFfP3BYrtuPPKMVjF2l83xP+T7GlIiOenRAo=";
+    hash = "sha256-ic09lH6gth+guuNqx3S4pWwcJgmr4SGfkDt0NibiNKM=";
   };
 
   nativeBuildInputs = [
