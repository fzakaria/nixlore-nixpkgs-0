From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbsplay: 0.0.102 -> 0.0.103
Date: Sun, 18 Oct 2026 20:29:57 +0000
Message-ID: <575741.patch.f2869db057da@nixpkgs.nixlore.dev>
In-Reply-To: <575741@nixpkgs.nixlore.dev>
References: <575741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575741/commits/f2869db057da998e115c4dc9f5dd9e1bc0456b0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gb/gbsplay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gb/gbsplay/package.nix b/pkgs/by-name/gb/gbsplay/package.nix
index 2f83334f1596..ca8725e56559 100644
--- a/pkgs/by-name/gb/gbsplay/package.nix
+++ b/pkgs/by-name/gb/gbsplay/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gbsplay";
-  version = "0.0.102";
+  version = "0.0.103";
 
   src = fetchFromGitHub {
     owner = "mmitch";
     repo = "gbsplay";
     tag = finalAttrs.version;
-    hash = "sha256-kjIjJVenemlUGptEFQhm3wxhbjlYdqKGDWhGdTtGUI4=";
+    hash = "sha256-6SmwGuTnzn97ZNlTkkx4BfhFqurAS8Ugr1sk5khmhJM=";
   };
 
   configureFlags = [
