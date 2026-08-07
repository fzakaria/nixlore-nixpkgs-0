From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] pantheon.elementary-greeter: fix version date
Date: Fri, 07 Aug 2026 01:26:16 +0000
Message-ID: <550063.patch.2e6c015dfd76@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/2e6c015dfd76f96a3a31d8c84555b80680ad27a9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/greeter/commit/5510466126f7aa3412a21c055d59f8eb5fcc8d29 was made at 2026-01-12
---
 pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
index 003d7b79e9fa..f7e9c2a2bef8 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
@@ -33,7 +33,7 @@
 
 stdenv.mkDerivation {
   pname = "elementary-greeter";
-  version = "8.1.2-unstable-2025-01-12";
+  version = "8.1.2-unstable-2026-01-12";
 
   src = fetchFromGitHub {
     owner = "elementary";
