From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] breitbandmessung: 3.9.1 -> 3.10.0
Date: Tue, 18 Nov 2025 21:56:53 +0000
Message-ID: <463007.patch.878b4c03a8a3@nixpkgs.nixlore.dev>
In-Reply-To: <463007@nixpkgs.nixlore.dev>
References: <463007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463007/commits/878b4c03a8a3e5888046a80192b4ebf4d2b59da5
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90b6f5143ab7caae398f9ec48b319a93ffcda76b)
---
 pkgs/by-name/br/breitbandmessung/sources.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/br/breitbandmessung/sources.nix b/pkgs/by-name/br/breitbandmessung/sources.nix
index 61a852250538..b54f4e587eaf 100644
--- a/pkgs/by-name/br/breitbandmessung/sources.nix
+++ b/pkgs/by-name/br/breitbandmessung/sources.nix
@@ -1,11 +1,11 @@
 {
-  version = "3.9.1";
+  version = "3.10.0";
   x86_64-linux = {
-    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.9.1-linux.deb";
-    sha256 = "sha256-BKfvV9oCzmIS/B1xoPmDELyT8MPLnGCoZ2sXk2aMh5A=";
+    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.10.0-linux.deb";
+    sha256 = "sha256-Lh1bVV7hp1XvQoeToxkOtT5Tdq7ayUDzR6D/VgDSIWQ=";
   };
   x86_64-darwin = {
-    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.9.1-mac.dmg";
-    sha256 = "sha256-NzxNOkncfZkaEaHqmrS4Xz0R5yly7yOff6+/czYgmB0=";
+    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.10.0-mac.dmg";
+    sha256 = "sha256-sdBOcjc4q3LUKwCz+gHisMtg4aH1I21R6/5T5IZ/ah8=";
   };
 }
