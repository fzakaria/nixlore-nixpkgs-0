From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gvm-libs: refactor
Date: Wed, 19 Nov 2025 18:31:49 +0000
Message-ID: <463256.patch.14e61be42c17@nixpkgs.nixlore.dev>
In-Reply-To: <463256@nixpkgs.nixlore.dev>
References: <463256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463256/commits/14e61be42c17d58cf2a1102208656032dfdd5f09
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvm-libs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gv/gvm-libs/package.nix b/pkgs/by-name/gv/gvm-libs/package.nix
index 56c56b8bef59..d5930d14e505 100644
--- a/pkgs/by-name/gv/gvm-libs/package.nix
+++ b/pkgs/by-name/gv/gvm-libs/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Libraries module for the Greenbone Vulnerability Management Solution";
     homepage = "https://github.com/greenbone/gvm-libs";
-    changelog = "https://github.com/greenbone/gvm-libs/releases/tag/v${version}";
+    changelog = "https://github.com/greenbone/gvm-libs/releases/tag/${src.tag}";
     license = with lib.licenses; [ gpl2Plus ];
     maintainers = with lib.maintainers; [ fab ];
     platforms = lib.platforms.linux;
