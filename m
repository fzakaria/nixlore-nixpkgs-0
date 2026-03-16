From: "Benjamin" <erdle.benjamin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finalmouse-udev-rules: 2025-08-15 -> 2026-01-27
Date: Mon, 16 Mar 2026 21:20:12 +0000
Message-ID: <500517.patch.3873d90da466@nixpkgs.nixlore.dev>
In-Reply-To: <500517@nixpkgs.nixlore.dev>
References: <500517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500517/commits/3873d90da46630be639d514004f5f2d0671657db
X-GitHub-Login: Loligh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finalmouse-udev-rules/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
index d21d8e4bfb53..56c9935c2da8 100644
--- a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
+++ b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   pname = "finalmouse-udev-rules";
-  version = "0-unstable-2025-08-15";
+  version = "0-unstable-2026-01-27";
 
   src = fetchFromGitHub {
     owner = "teamfinalmouse";
     repo = "xpanel-linux-permissions";
-    rev = "6b200ec39f1fa31edf6648f5ec3d5738c3770530";
-    hash = "sha256-Bo8XBvrUlZe0eVQlNQGb0xuTb+wecipsHwLdZpK0dUQ=";
+    rev = "13923c07d4739b3c698c3155e37e3770ba61705c";
+    hash = "sha256-nBAXMsuJKasEccljZ97IL0eXtDK44pKba8IGGZlh7JU=";
   };
 
   dontUnpack = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    install -Dpm644 $src/99-finalmouse.rules $out/lib/udev/rules.d/70-finalmouse.rules
+    install -Dpm644 $src/70-finalmouse.rules $out/lib/udev/rules.d/70-finalmouse.rules
 
     runHook postInstall
   '';
