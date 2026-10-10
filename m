From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] browsers: 0.7.5 -> 0.8.0
Date: Sat, 10 Oct 2026 02:01:41 +0000
Message-ID: <572317.patch.3339639e0523@nixpkgs.nixlore.dev>
In-Reply-To: <572317@nixpkgs.nixlore.dev>
References: <572317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572317/commits/3339639e052331cef73a6e0661a05096c6a866ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/browsers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
index f7448077f1ac..15548070b9c1 100644
--- a/pkgs/by-name/br/browsers/package.nix
+++ b/pkgs/by-name/br/browsers/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "browsers";
-  version = "0.7.5";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "Browsers-software";
     repo = "browsers";
     tag = finalAttrs.version;
-    hash = "sha256-mbYtoWfnDgE7UkXh9KpAtFx6YvNryMv11ntkrXclHaA=";
+    hash = "sha256-yKFwQP1anULcfW4TeYgHSodCwY85TRlJ0kl5nuRa0jw=";
   };
 
-  cargoHash = "sha256-g21oIo5qozXK3XvHV/1bM6vFE0DLIMykY0m0WLk16t4=";
+  cargoHash = "sha256-1n8zOn0mh7lyrvmqrSOj9xlXt2gPOEPxGy5WwiC4ZfA=";
 
   nativeBuildInputs = [
     pkg-config
