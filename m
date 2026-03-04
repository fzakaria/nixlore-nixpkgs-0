From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fb303: 2026.07.27.00 -> 2026.08.31.00
Date: Wed, 04 Mar 2026 06:56:33 +0000
Message-ID: <496500.patch.33b376ee2e53@nixpkgs.nixlore.dev>
In-Reply-To: <496500@nixpkgs.nixlore.dev>
References: <496500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496500/commits/33b376ee2e531ef35f68eb20ee285694eeae5e1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fb303/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fb/fb303/package.nix b/pkgs/by-name/fb/fb303/package.nix
index 4d390d8fee6b..a8d617e0f43d 100644
--- a/pkgs/by-name/fb/fb303/package.nix
+++ b/pkgs/by-name/fb/fb303/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fb303";
-  version = "2026.07.27.00";
+  version = "2026.08.31.00";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "fb303";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-euqoTxNizn4cA9UY/U6X6m2bV1owEuqEQIDEiDM9n5w=";
+    hash = "sha256-ptMhbmStPbQKbRwCjAFS9aO3CBk5gv/15OJEBoxXhFA=";
   };
 
   nativeBuildInputs = [
