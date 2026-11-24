From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lagrange: 2.0.3 -> 2.0.4
Date: Tue, 24 Nov 2026 00:02:24 +0000
Message-ID: <592332.patch.3ee64c4d0980@nixpkgs.nixlore.dev>
In-Reply-To: <592332@nixpkgs.nixlore.dev>
References: <592332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592332/commits/3ee64c4d0980e3251d2a89f4958b45b95652d6b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lagrange/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lagrange/package.nix b/pkgs/by-name/la/lagrange/package.nix
index 34fa2aab5f99..5dab101eb35d 100644
--- a/pkgs/by-name/la/lagrange/package.nix
+++ b/pkgs/by-name/la/lagrange/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lagrange";
-  version = "2.0.3";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "skyjake";
     repo = "lagrange";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kfp0uLTwZlxeBTzKADFCXx8dPMnOQukP4eGjPEz3hUg=";
+    hash = "sha256-HKywr8GRGieIXNjmXj7t46lDoMjhAhsbX2eyFqjWGsY=";
   };
 
   nativeBuildInputs = [
