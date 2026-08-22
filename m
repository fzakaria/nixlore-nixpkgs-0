From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fulcrum: 2.1.1 -> 2.1.2
Date: Sat, 22 Aug 2026 22:11:24 +0000
Message-ID: <555521.patch.16f50a0f4940@nixpkgs.nixlore.dev>
In-Reply-To: <555521@nixpkgs.nixlore.dev>
References: <555521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555521/commits/16f50a0f49406361a50d083c60604233abbcc72b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fulcrum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fulcrum/package.nix b/pkgs/by-name/fu/fulcrum/package.nix
index e5f2536e39f6..4c3ac6fc6ba8 100644
--- a/pkgs/by-name/fu/fulcrum/package.nix
+++ b/pkgs/by-name/fu/fulcrum/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fulcrum";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "cculianu";
     repo = "Fulcrum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ygUzDhqUDeoNgNNXjuIfcy1b5B1KxDGBV4dMdn83GR8=";
+    hash = "sha256-a2i6tG2PFV0nXmy5Hx17Brwe/hRSpFs3DKtEB1uy/Wk=";
   };
 
   nativeBuildInputs = [
