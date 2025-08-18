From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pigment: 0.5.0 -> 0.5.1
Date: Mon, 18 Aug 2025 03:26:56 +0000
Message-ID: <434629.patch.3834170b4ece@nixpkgs.nixlore.dev>
In-Reply-To: <434629@nixpkgs.nixlore.dev>
References: <434629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434629/commits/3834170b4ece1148acbd05ad0b81b05db35bf0bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigment/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pigment/package.nix b/pkgs/by-name/pi/pigment/package.nix
index 95135595e94b..5363109558c5 100644
--- a/pkgs/by-name/pi/pigment/package.nix
+++ b/pkgs/by-name/pi/pigment/package.nix
@@ -15,7 +15,7 @@
   nix-update-script,
 }:
 let
-  version = "0.5.0";
+  version = "0.5.1";
 in
 python3Packages.buildPythonApplication {
   pname = "pigment";
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication {
     owner = "Jeffser";
     repo = "Pigment";
     tag = version;
-    hash = "sha256-VwqCv2IPxPKT/6PDk8sosAIZlyu8zl5HDQEaIRWlJKg=";
+    hash = "sha256-tWWDX1njnI1FOZhTUE1i+5pqZeLZFzHBrfoGFHCKnX0=";
   };
 
   nativeBuildInputs = [
