From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diylc: 6.10.0 -> 6.11.0
Date: Sun, 22 Nov 2026 09:45:09 +0000
Message-ID: <591672.patch.804be898f402@nixpkgs.nixlore.dev>
In-Reply-To: <591672@nixpkgs.nixlore.dev>
References: <591672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591672/commits/804be898f4024703f4cde9652bc7ea7da77b91a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diylc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diylc/package.nix b/pkgs/by-name/di/diylc/package.nix
index 0c041207be0b..b7beb1fc9433 100644
--- a/pkgs/by-name/di/diylc/package.nix
+++ b/pkgs/by-name/di/diylc/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "diylc";
-  version = "6.10.0";
+  version = "6.11.0";
 
   src = fetchurl {
     url = "https://github.com/bancika/diy-layout-creator/releases/download/v${finalAttrs.version}/diylc-${finalAttrs.version}-universal.zip";
-    hash = "sha256-YwuA7QFY3+HZOkvHbp/mV2HzBG4iY14qrYFtJ/A+AMY=";
+    hash = "sha256-zlQ1MOz++hybI0i7H0yZ/GhSNZQRut9+w22QNqsrTs0=";
   };
 
   nativeBuildInputs = [
