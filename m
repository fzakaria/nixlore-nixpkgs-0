From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] wayst: fix version date
Date: Fri, 07 Aug 2026 01:27:12 +0000
Message-ID: <550063.patch.0473cd749709@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/0473cd7497099011954f014670999dac524c63ab
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/91861/wayst/commit/f8b218eec1af706fd5ae287f5073e6422eb8b6d8 was made at 2023-06-06
---
 pkgs/by-name/wa/wayst/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayst/package.nix b/pkgs/by-name/wa/wayst/package.nix
index 73d75c4b7e36..7c51f0bc83c3 100644
--- a/pkgs/by-name/wa/wayst/package.nix
+++ b/pkgs/by-name/wa/wayst/package.nix
@@ -39,7 +39,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "wayst";
-  version = "0-unstable-2023-07-16";
+  version = "0-unstable-2023-06-06";
 
   src = fetchFromGitHub {
     owner = "91861";
