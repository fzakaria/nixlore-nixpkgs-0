From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsel: 3.6.0 -> 3.7.0
Date: Mon, 17 Aug 2026 04:26:49 +0000
Message-ID: <553518.patch.609d50652459@nixpkgs.nixlore.dev>
In-Reply-To: <553518@nixpkgs.nixlore.dev>
References: <553518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553518/commits/609d50652459c0613327489e33456118f7944fe8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fs/fsel/package.nix b/pkgs/by-name/fs/fsel/package.nix
index 3d2e3da4ef74..d52e81569689 100644
--- a/pkgs/by-name/fs/fsel/package.nix
+++ b/pkgs/by-name/fs/fsel/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fsel";
-  version = "3.6.0";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "Mjoyufull";
     repo = "fsel";
     tag = finalAttrs.version;
-    hash = "sha256-yUenkuZ5ryUSpeGjJPO7xgbMObZ5SeBs8/LKU3ROo4g=";
+    hash = "sha256-MS48+slpKN9WTWaBfVJlTy3uxcsLhP5GFHbZEQNNKkE=";
   };
 
-  cargoHash = "sha256-WmHrMALgP52OJH1acrB7DMgo/8FMgksPyXpeRL9Q7s0=";
+  cargoHash = "sha256-ChyjWuRLEzF6E+M/atZFE+7eDNNDgcCv/WRYuNnX134=";
 
   nativeBuildInputs = [
     installShellFiles
