From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-dash: 4.26.2 -> 4.26.3
Date: Sat, 14 Nov 2026 07:39:18 +0000
Message-ID: <588005.patch.a5da932b3910@nixpkgs.nixlore.dev>
In-Reply-To: <588005@nixpkgs.nixlore.dev>
References: <588005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588005/commits/a5da932b3910d114c26c84741d6e45c486ee9a09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-dash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-dash/package.nix b/pkgs/by-name/gh/gh-dash/package.nix
index 8543740c5f35..55fa615e11de 100644
--- a/pkgs/by-name/gh/gh-dash/package.nix
+++ b/pkgs/by-name/gh/gh-dash/package.nix
@@ -8,13 +8,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh-dash";
-  version = "4.26.2";
+  version = "4.26.3";
 
   src = fetchFromGitHub {
     owner = "dlvhdr";
     repo = "gh-dash";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ohhNiuEwt22vzwPBLz+1yWEFakaP6oKJGB070KdQu40=";
+    hash = "sha256-OxU3gJyRD37nHzk2UyB3eQwulKmftcE8ZPsUZbJXHe0=";
   };
 
   vendorHash = "sha256-edFzZpM1DIwFnMLQlOuh5c8CFzYm3X2YheGFDgOLZ0I=";
