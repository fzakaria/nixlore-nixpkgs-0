From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flood: fix pnpmDeps checksum
Date: Tue, 22 Jul 2025 16:15:44 +0000
Message-ID: <427493.patch.d8719aa1a25a@nixpkgs.nixlore.dev>
In-Reply-To: <427493@nixpkgs.nixlore.dev>
References: <427493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427493/commits/d8719aa1a25a9775e18ccef1751ebf6ceb56769d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flood/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flood/package.nix b/pkgs/by-name/fl/flood/package.nix
index 23919b8fa6b8..d1eaf70777f3 100644
--- a/pkgs/by-name/fl/flood/package.nix
+++ b/pkgs/by-name/fl/flood/package.nix
@@ -23,8 +23,8 @@ buildNpmPackage rec {
   dontNpmPrune = true;
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    fetcherVersion = 1;
-    hash = "sha256-xoCRZUJkdR4X5hszM5gaOyWXLNCbzG5CzF+6OXGEy1k=";
+    fetcherVersion = 2;
+    hash = "sha256-a2ii7sPF/m0fJeS6Y4Ueu2z+oXB1s7Bqh/yv1Zj+RMw=";
   };
 
   passthru = {
