From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screenly-cli: 1.2.1 -> 26.11.0
Date: Mon, 14 Sep 2026 22:10:15 +0000
Message-ID: <563353.patch.e8d367ccc707@nixpkgs.nixlore.dev>
In-Reply-To: <563353@nixpkgs.nixlore.dev>
References: <563353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563353/commits/e8d367ccc70710c9db6f2809a545c3350dcfc0cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screenly-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/screenly-cli/package.nix b/pkgs/by-name/sc/screenly-cli/package.nix
index aea09f96323b..1f614a63eecb 100644
--- a/pkgs/by-name/sc/screenly-cli/package.nix
+++ b/pkgs/by-name/sc/screenly-cli/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "screenly-cli";
-  version = "1.2.1";
+  version = "26.11.0";
 
   src = fetchFromGitHub {
     owner = "screenly";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w8aEga+DoEUr9KV079RjQHKMx2253DS6cKDzyGWCdZI=";
+    hash = "sha256-R0HRwEsQeVECqghVqMaW4y7zMpTyt8TL7bORcPgRWa8=";
   };
 
-  cargoHash = "sha256-2T3/9DtW43OwjMTeqmR4Bg8miu245DhAS+pQbx85k24=";
+  cargoHash = "sha256-+tzKJ0Q1Cm3U/EtIvu1MeOPbFLjVowmj6rGGnuvSQcY=";
 
   nativeBuildInputs = [
     pkg-config
