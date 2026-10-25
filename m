From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2026-10-24 -> 0-unstable-2026-10-25
Date: Sun, 25 Oct 2026 16:08:44 +0000
Message-ID: <578871.patch.20c33221ca44@nixpkgs.nixlore.dev>
In-Reply-To: <578871@nixpkgs.nixlore.dev>
References: <578871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578871/commits/20c33221ca444a8018561278ffab2843f4d1ab5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 8fe4cb0966b2..09d495061251 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -65,13 +65,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2026-10-24";
+  version = "0-unstable-2026-10-25";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "7e15f8e935189b116dd178537849f2e1c94ed764";
-    hash = "sha256-xsvPE6mpbHreBvIfbmpONQywlUkE6uF6dZKzHU8M/eE=";
+    rev = "7abc8ff1286031d599c087ef21a02fda5c8ebb9a";
+    hash = "sha256-w7+HVeOiWuydkKdZpCcwocib00FwYe/jDeTSXGBKUKg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
