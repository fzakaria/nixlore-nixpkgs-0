From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-authenticator: 1.0.0 -> 1.1.0
Date: Wed, 03 Sep 2025 00:32:21 +0000
Message-ID: <439756.patch.099c632d4d2b@nixpkgs.nixlore.dev>
In-Reply-To: <439756@nixpkgs.nixlore.dev>
References: <439756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439756/commits/099c632d4d2bf01bc1c7b58f59ea26d1369e2276
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-authenticator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-authenticator/package.nix b/pkgs/by-name/pr/proton-authenticator/package.nix
index fae6ac5f2bd2..17c6f8b50eba 100644
--- a/pkgs/by-name/pr/proton-authenticator/package.nix
+++ b/pkgs/by-name/pr/proton-authenticator/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-authenticator";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchurl {
     url = "https://proton.me/download/authenticator/linux/ProtonAuthenticator_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-Ri6U7tuQa5nde4vjagQKffWgGXbZtANNmeph1X6PFuM=";
+    hash = "sha256-XXrh+fhLqch/Asc3tE1BfQELoh4bigA8oSuYGT0eepg=";
   };
 
   dontConfigure = true;
