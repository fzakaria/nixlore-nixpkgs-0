From: "Jake Stanger" <mail@jstanger.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix formatting
Date: Fri, 26 Sep 2025 08:15:51 +0000
Message-ID: <446271.patch.82f58b8c301e@nixpkgs.nixlore.dev>
In-Reply-To: <446271@nixpkgs.nixlore.dev>
References: <446271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446271/commits/82f58b8c301eeb3757adeadf156776a1488bc82f
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ironbar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
index 2cfbdadceb93..1d13cc0acc98 100644
--- a/pkgs/by-name/ir/ironbar/package.nix
+++ b/pkgs/by-name/ir/ironbar/package.nix
@@ -62,8 +62,8 @@ rustPlatform.buildRustPackage rec {
   ++ lib.optionals (hasFeature "cairo") [ luajit ]
   ++ lib.optionals (hasFeature "tray") [ libdbusmenu-gtk3 ]
   ++ lib.optionals (hasFeature "keyboard") [
-       libinput
-       libevdev
+    libinput
+    libevdev
   ];
 
   nativeBuildInputs = [
