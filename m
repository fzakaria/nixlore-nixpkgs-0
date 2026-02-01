From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mingtest: set pname
Date: Sun, 01 Feb 2026 01:17:42 +0000
Message-ID: <485790.patch.de2121264b96@nixpkgs.nixlore.dev>
In-Reply-To: <485790@nixpkgs.nixlore.dev>
References: <485790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485790/commits/de2121264b96c986025f6e95474cdc1517824495
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mingtest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mingtest/package.nix b/pkgs/by-name/mi/mingtest/package.nix
index 225f32e4c875..fe14c314dbf5 100644
--- a/pkgs/by-name/mi/mingtest/package.nix
+++ b/pkgs/by-name/mi/mingtest/package.nix
@@ -6,7 +6,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "mingtest";
+  pname = "mingtest";
   version = "0.2.1";
   src = fetchFromGitHub {
     owner = "craflin";
