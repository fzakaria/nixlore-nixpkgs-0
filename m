From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quickgui: pin flutter to flutter332
Date: Thu, 14 Aug 2025 22:22:03 +0000
Message-ID: <433803.patch.96047df611bf@nixpkgs.nixlore.dev>
In-Reply-To: <433803@nixpkgs.nixlore.dev>
References: <433803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433803/commits/96047df611bf10c7726a8bc050d4f68ac63eafb5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickgui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quickgui/package.nix b/pkgs/by-name/qu/quickgui/package.nix
index 2080dc8be4e5..e8a91a6d31f7 100644
--- a/pkgs/by-name/qu/quickgui/package.nix
+++ b/pkgs/by-name/qu/quickgui/package.nix
@@ -3,10 +3,10 @@
   makeDesktopItem,
   copyDesktopItems,
   lib,
-  flutter,
+  flutter332,
   quickemu,
 }:
-flutter.buildFlutterApplication rec {
+flutter332.buildFlutterApplication rec {
   pname = "quickgui";
   version = "1.2.10";
   src = fetchFromGitHub {
