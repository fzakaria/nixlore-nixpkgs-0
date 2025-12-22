From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipper2: 1.5.4 -> 2.0.1
Date: Mon, 22 Dec 2025 23:54:28 +0000
Message-ID: <473447.patch.a1194fb8d10d@nixpkgs.nixlore.dev>
In-Reply-To: <473447@nixpkgs.nixlore.dev>
References: <473447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473447/commits/a1194fb8d10df2ca4745441654986a3530365a75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipper2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clipper2/package.nix b/pkgs/by-name/cl/clipper2/package.nix
index c250a2e55fa5..7bd1361a4f9a 100644
--- a/pkgs/by-name/cl/clipper2/package.nix
+++ b/pkgs/by-name/cl/clipper2/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clipper2";
-  version = "1.5.4";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "AngusJohnson";
     repo = "Clipper2";
-    rev = "Clipper2_${finalAttrs.version}";
-    hash = "sha256-2vZXxT5hISz2xbWbvYNGTrq9QovTjNwUK103iVtz8ok=";
+    tag = "Clipper2_${finalAttrs.version}";
+    hash = "sha256-Pqmrj9SDooM+VU4ObQrtaU9+GN//FsD+Brp+OsN0cPM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/CPP";
