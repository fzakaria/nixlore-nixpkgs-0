From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jigmo: 20230816 -> 20250912
Date: Mon, 15 Dec 2025 11:40:22 +0000
Message-ID: <471008.patch.b220394c0c36@nixpkgs.nixlore.dev>
In-Reply-To: <471008@nixpkgs.nixlore.dev>
References: <471008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471008/commits/b220394c0c3698bf7924f5ad52c7d5257b817116
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jigmo/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jigmo/package.nix b/pkgs/by-name/ji/jigmo/package.nix
index 0734fee1ea22..b69a71312c68 100644
--- a/pkgs/by-name/ji/jigmo/package.nix
+++ b/pkgs/by-name/ji/jigmo/package.nix
@@ -6,11 +6,12 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "jigmo";
-  version = "20230816";
+  version = "20250912";
 
   src = fetchzip {
     url = "https://kamichikoichi.github.io/jigmo/Jigmo-${version}.zip";
-    hash = "sha256-wBec7IiUneqCEyY704Wi6F6WG0Z1KK7gBGcJhRjrRDc=";
+    hash = "sha256-Z9WYPqNjHqnYjRndxtHsQ9XhFshMR50hVkQsXgUMKE8=";
+    stripRoot = false;
   };
 
   installPhase = ''
