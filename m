From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pe-bear: 0.7.1 -> 0.7.2
Date: Fri, 05 Jun 2026 21:41:56 +0000
Message-ID: <528594.patch.2147efda6fad@nixpkgs.nixlore.dev>
In-Reply-To: <528594@nixpkgs.nixlore.dev>
References: <528594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528594/commits/2147efda6fadfd845332b287c59f170df72c80b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pe-bear/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/pe-bear/package.nix b/pkgs/by-name/pe/pe-bear/package.nix
index aa4793209a9c..2e55efbd8ac0 100644
--- a/pkgs/by-name/pe/pe-bear/package.nix
+++ b/pkgs/by-name/pe/pe-bear/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pe-bear";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "hasherezade";
     repo = "pe-bear";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jWRO0vO601IijFo7nu0SMF8inEXWLzv+Ni1nlJfGqhQ=";
+    hash = "sha256-a/MAxJxr0FavWd+0Zdv8LH6hJ3HTLpj3Nmaz3yGgMGA=";
     fetchSubmodules = true;
   };
 
