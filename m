From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elektroid: 3.3.2 -> 3.4
Date: Sat, 22 Aug 2026 09:32:54 +0000
Message-ID: <555337.patch.5eaca5db1af4@nixpkgs.nixlore.dev>
In-Reply-To: <555337@nixpkgs.nixlore.dev>
References: <555337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555337/commits/5eaca5db1af4523df34db3d28e90ae9c1d276cb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elektroid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elektroid/package.nix b/pkgs/by-name/el/elektroid/package.nix
index 570a98ae3ce5..c94d31996360 100644
--- a/pkgs/by-name/el/elektroid/package.nix
+++ b/pkgs/by-name/el/elektroid/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "elektroid";
-  version = "3.3.2";
+  version = "3.4";
 
   src = fetchFromGitHub {
     owner = "dagargo";
     repo = "elektroid";
     rev = finalAttrs.version;
-    hash = "sha256-ozpc2+sXOedmYYXdIH6HibGszLyKsT8QYS0Trhem6kI=";
+    hash = "sha256-9ySyjhnFXn4xzLjHbbo+WSpzQINsXKPgETdlJ4eqgvQ=";
   };
 
   nativeBuildInputs = [
