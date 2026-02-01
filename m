From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raygui: set pname
Date: Sun, 01 Feb 2026 23:06:51 +0000
Message-ID: <486078.patch.a75f02292621@nixpkgs.nixlore.dev>
In-Reply-To: <486078@nixpkgs.nixlore.dev>
References: <486078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486078/commits/a75f0229262166b1c098d348d50f0323f22f8c25
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raygui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/raygui/package.nix b/pkgs/by-name/ra/raygui/package.nix
index d0569b39fe8e..f008e1659bfb 100644
--- a/pkgs/by-name/ra/raygui/package.nix
+++ b/pkgs/by-name/ra/raygui/package.nix
@@ -5,7 +5,7 @@
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
-  name = "raygui";
+  pname = "raygui";
   version = "4.0";
 
   src = fetchFromGitHub {
