From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwninit: 3.3.2 -> 3.3.3
Date: Tue, 28 Jul 2026 02:53:36 +0000
Message-ID: <546529.patch.368b07acd8be@nixpkgs.nixlore.dev>
In-Reply-To: <546529@nixpkgs.nixlore.dev>
References: <546529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546529/commits/368b07acd8bef36483dcba4a091b72916b61add1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwninit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pw/pwninit/package.nix b/pkgs/by-name/pw/pwninit/package.nix
index 8bc552e4da9e..562e081aa499 100644
--- a/pkgs/by-name/pw/pwninit/package.nix
+++ b/pkgs/by-name/pw/pwninit/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pwninit";
-  version = "3.3.2";
+  version = "3.3.3";
 
   src = fetchFromGitHub {
     owner = "io12";
     repo = "pwninit";
     rev = finalAttrs.version;
-    sha256 = "sha256-WKOndOkaKr+dUnx61LW6ZZxUFUESerjE5W6hgLA3n1o=";
+    sha256 = "sha256-Gy7W2caZSD/fXzcGpYEzpotEAmYF48UeDUNWN4rbOTs=";
   };
 
   buildInputs = [
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
   doCheck = false; # there are no tests to run
 
-  cargoHash = "sha256-KMvaKTNC84K6N0NAZizK9M1nP4rV4cfwlOTI/HidQYc=";
+  cargoHash = "sha256-m0Bdx2ayLCTCJXCl7YUKfxka1qUVSFm9LNLICEjEfY4=";
 
   meta = {
     description = "Automate starting binary exploit challenges";
