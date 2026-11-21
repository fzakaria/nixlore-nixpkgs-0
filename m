From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kreya: 1.21.0 -> 1.22.0
Date: Sat, 21 Nov 2026 00:51:33 +0000
Message-ID: <591106.patch.3fbdb280c494@nixpkgs.nixlore.dev>
In-Reply-To: <591106@nixpkgs.nixlore.dev>
References: <591106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591106/commits/3fbdb280c49446705e034c10e60d3cc52045b5b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kreya/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
index 73582bda854e..c6db8d210215 100644
--- a/pkgs/by-name/kr/kreya/package.nix
+++ b/pkgs/by-name/kr/kreya/package.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kreya";
-  version = "1.21.0";
+  version = "1.22.0";
 
   src = fetchurl {
     url = "https://stable-downloads.kreya.app/${finalAttrs.version}/Kreya-linux-x64.tar.gz";
-    hash = "sha256-ZNSK+L9hLDZi1YuWtlKfjRaX/4CqPHWI9jfNDU6tjmw=";
+    hash = "sha256-rWnHO/ephcPr8gGrKCMmq6c8W7MwttXcaJW5KWmO614=";
   };
   sourceRoot = ".";
 
