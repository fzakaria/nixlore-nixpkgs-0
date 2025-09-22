From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bzmenu: 0.2.1 -> 0.3.0
Date: Mon, 22 Sep 2025 21:32:21 +0000
Message-ID: <445341.patch.8acf3c0933df@nixpkgs.nixlore.dev>
In-Reply-To: <445341@nixpkgs.nixlore.dev>
References: <445341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445341/commits/8acf3c0933df006de006659622dc376e264d2c44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bz/bzmenu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bz/bzmenu/package.nix b/pkgs/by-name/bz/bzmenu/package.nix
index a6f89e8e8f16..f8204bef30cc 100644
--- a/pkgs/by-name/bz/bzmenu/package.nix
+++ b/pkgs/by-name/bz/bzmenu/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "bzmenu";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "e-tho";
     repo = "bzmenu";
     tag = "v${version}";
-    hash = "sha256-42ZiENkqFXFhtqn26r9AIsG9sE+W0nGxm2zKdcbY5ss=";
+    hash = "sha256-5Xb/7DhwZ3hLO1rAceMaR3ifgI36Sn+W+S7PN8EOdOQ=";
   };
 
-  cargoHash = "sha256-DvnWw4yH4ghFb368cms981pENez0zTgvpMghDTrah50=";
+  cargoHash = "sha256-zTwgWk5ix1TGTi8rZjznJqdHbgnRHjA42Ly7PQQiMZw=";
 
   nativeBuildInputs = [
     pkg-config
