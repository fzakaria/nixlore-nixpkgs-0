From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calamares: 3.4.2 -> 3.4.3
Date: Fri, 11 Sep 2026 01:00:12 +0000
Message-ID: <562055.patch.62b56ee4d6b7@nixpkgs.nixlore.dev>
In-Reply-To: <562055@nixpkgs.nixlore.dev>
References: <562055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562055/commits/62b56ee4d6b7260e2ddf8b6d6104c218c8931253
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calamares/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calamares/package.nix b/pkgs/by-name/ca/calamares/package.nix
index 2db37990634d..d17a010953da 100644
--- a/pkgs/by-name/ca/calamares/package.nix
+++ b/pkgs/by-name/ca/calamares/package.nix
@@ -38,13 +38,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "calamares";
-  version = "3.4.2";
+  version = "3.4.3";
 
   src = fetchFromCodeberg {
     owner = "Calamares";
     repo = "calamares";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/foh3NKXTaNmP+x18t+GeAz7qv4e/TyspSEln8mMH4I=";
+    hash = "sha256-ftodSqhgf2Y5B7ZMiBS0Z1IvGq6fBYF7439O/Mi7XWo=";
   };
 
   patches = [
