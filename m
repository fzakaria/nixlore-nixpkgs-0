From: "Alexander Nabokikh" <alexander.nabokikh@olx.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kara: 0.7.3 -> 0.8.0
Date: Tue, 13 Jan 2026 17:17:36 +0000
Message-ID: <479751.patch.33ea9989c00b@nixpkgs.nixlore.dev>
In-Reply-To: <479751@nixpkgs.nixlore.dev>
References: <479751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479751/commits/33ea9989c00b84cac6c89801698c2fd3829a762f
X-GitHub-Login: AlexNabokikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kara/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
index 13a897f24c85..6c255ea2e7ca 100644
--- a/pkgs/by-name/ka/kara/package.nix
+++ b/pkgs/by-name/ka/kara/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kara";
-  version = "0.7.3";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "dhruv8sh";
     repo = "kara";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-an0tA1YQU/wpaY4y6lQfOFiUYm6aLmVTC1M5sukARVA=";
+    hash = "sha256-gdYwgHNnkvayd7GK9H8AZHeKL589hU6MN9DXiUkSU3A=";
   };
 
   installPhase = ''
