From: "wololo" <somedudz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updated tetrio-desktop to v10
Date: Tue, 25 Nov 2025 07:43:49 +0000
Message-ID: <464833.patch.05582c5ef03c@nixpkgs.nixlore.dev>
In-Reply-To: <464833@nixpkgs.nixlore.dev>
References: <464833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464833/commits/05582c5ef03cfd19fce2e613d02233bd1d9afaf3
X-GitHub-Login: i-am-wololo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
index e258e486ba93..4f8fcfcddc89 100644
--- a/pkgs/by-name/te/tetrio-desktop/package.nix
+++ b/pkgs/by-name/te/tetrio-desktop/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tetrio-desktop";
-  version = "9";
+  version = "10";
 
   src = fetchzip {
     url = "https://tetr.io/about/desktop/builds/${finalAttrs.version}/TETR.IO%20Setup.deb";
-    hash = "sha256-TgegFy+sHjv0ILaiLO1ghyUhKXoj8v43ACJOJhKyI0c=";
+    hash = "sha256-2FtFCajNEj7O8DGangDecs2yeKbufYLx1aZb3ShnYvw=";
     nativeBuildInputs = [ dpkg ];
   };
 
