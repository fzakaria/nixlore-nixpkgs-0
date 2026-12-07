From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prime-server: 0.13.1 -> 0.13.2
Date: Mon, 07 Dec 2026 23:19:43 +0000
Message-ID: <598999.patch.b5303c9740a0@nixpkgs.nixlore.dev>
In-Reply-To: <598999@nixpkgs.nixlore.dev>
References: <598999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598999/commits/b5303c9740a0d9d04fe0a33dedcfdf99b9191a8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prime-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prime-server/package.nix b/pkgs/by-name/pr/prime-server/package.nix
index 7224dae07643..61f661c44e07 100644
--- a/pkgs/by-name/pr/prime-server/package.nix
+++ b/pkgs/by-name/pr/prime-server/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prime-server";
-  version = "0.13.1";
+  version = "0.13.2";
 
   src = fetchFromGitHub {
     owner = "kevinkreiser";
     repo = "prime_server";
     tag = finalAttrs.version;
-    hash = "sha256-B6vy/y4PDEpnxXuMpAisBq5avNpW84q/+9zbuNBOnko=";
+    hash = "sha256-xceTw7vfnT/k/yT60/jrwXxPBV3hQrPz/3RMLXwkLms=";
     fetchSubmodules = true;
   };
 
