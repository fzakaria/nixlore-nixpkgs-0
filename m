From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chameleon-cli: 2.1.0-unstable-2025-09-02 -> 2.1.0-unstable-2025-09-12
Date: Mon, 15 Sep 2025 07:28:01 +0000
Message-ID: <443083.patch.2a5f75635f76@nixpkgs.nixlore.dev>
In-Reply-To: <443083@nixpkgs.nixlore.dev>
References: <443083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443083/commits/2a5f75635f760330bf3780425e52e506a913d9e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chameleon-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chameleon-cli/package.nix b/pkgs/by-name/ch/chameleon-cli/package.nix
index bba8aabbef03..7f5abc9b02f1 100644
--- a/pkgs/by-name/ch/chameleon-cli/package.nix
+++ b/pkgs/by-name/ch/chameleon-cli/package.nix
@@ -21,14 +21,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chameleon-cli";
-  version = "2.1.0-unstable-2025-09-02";
+  version = "2.1.0-unstable-2025-09-12";
 
   src = fetchFromGitHub {
     owner = "RfidResearchGroup";
     repo = "ChameleonUltra";
-    rev = "964904fbfad182d6d97b72eef1ad6ec7d2fdfb79";
+    rev = "8998621a47011008df23be9a56b1fc9ce1a64ac3";
     sparseCheckout = [ "software" ];
-    hash = "sha256-SYtDmfheXZvjI0bttfXZPtjRV9jIL+9OSitA11rR2Ng=";
+    hash = "sha256-I+sWxwFdZ5nozxv8Z1TsEHpMbcMHGhKAw3xI7DzyjIA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/software";
