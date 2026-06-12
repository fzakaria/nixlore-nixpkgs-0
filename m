From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scarlett2: 0-unstable-2024-04-06 -> 1.0
Date: Fri, 12 Jun 2026 14:15:00 +0000
Message-ID: <531046.patch.05c9e1b26d6e@nixpkgs.nixlore.dev>
In-Reply-To: <531046@nixpkgs.nixlore.dev>
References: <531046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531046/commits/05c9e1b26d6e379b9db614d9cec19ec308be8be2
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scarlett2/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scarlett2/package.nix b/pkgs/by-name/sc/scarlett2/package.nix
index 30eb6364b48c..65cb1c88139d 100644
--- a/pkgs/by-name/sc/scarlett2/package.nix
+++ b/pkgs/by-name/sc/scarlett2/package.nix
@@ -13,8 +13,8 @@ let
   firmwareSrc = fetchFromGitHub {
     owner = "geoffreybennett";
     repo = "scarlett2-firmware";
-    rev = "f628dfb4d2e874b2078dbb43e8c1d59dd6553dd1";
-    hash = "sha256-s61eyS47SuIbK9KR59XxHpybvl9tHFWPLkpHmdqwO24=";
+    rev = "a81d62812903cddde15f6d84d07152802cab10b2";
+    hash = "sha256-r1Wj9cq8+HwXOrC5OIsC8D0XuN8WpqvZPdPWAH1Ohfs=";
   };
 
 in
@@ -22,13 +22,13 @@ stdenv.mkDerivation {
 
   pname = "scarlett2";
 
-  version = "0-unstable-2024-04-06";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "geoffreybennett";
     repo = "scarlett2";
-    rev = "1c262bcac11bceb6da8334b8f5b56d3c9331bfc8";
-    hash = "sha256-yhmXVfys300NwZ8UJ7WvOyNkGP3OkIVoRaToF+SenQA=";
+    rev = "1.0";
+    hash = "sha256-GfWfIOQfH5SoBdExIT1p/OHXJG2pwzTW/RS8Rs4QSGQ=";
   };
 
   buildInputs = [
