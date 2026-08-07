From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] fcitx5-rose-pine: fix version date
Date: Fri, 07 Aug 2026 01:26:20 +0000
Message-ID: <550063.patch.1317030017f9@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/1317030017f948d4e4c5ef7c6bc52cb6b0c5f895
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rose-pine/fcitx5/commit/148de09929c2e2f948376bb23bc25d72006403bc was made at 2023-03-07
---
 pkgs/by-name/fc/fcitx5-rose-pine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
index eede613baa7b..59b64ec685ba 100644
--- a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
+++ b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "fcitx5-rose-pine";
-  version = "0-unstable-2024-03-01";
+  version = "0-unstable-2023-03-07";
 
   src = fetchFromGitHub {
     owner = "rose-pine";
