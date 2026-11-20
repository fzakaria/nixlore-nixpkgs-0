From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: 46.10.0.36042 -> 46.10.0.36183
Date: Fri, 20 Nov 2026 04:30:19 +0000
Message-ID: <590735.patch.3300cdce9a3f@nixpkgs.nixlore.dev>
In-Reply-To: <590735@nixpkgs.nixlore.dev>
References: <590735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590735/commits/3300cdce9a3f555eae718dec2478a1d3cfd9f050
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index f2275b74bb01..52cb802ffb3c 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -58,11 +58,11 @@
 
 stdenv.mkDerivation rec {
   pname = "webex";
-  version = "46.10.0.36042";
+  version = "46.10.0.36183";
 
   src = fetchurl {
-    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-2004-Gold/20261012153959/Webex_ubuntu.7z";
-    sha256 = "767e18038826c2c8a7fb3ef99e397f4dbfd3797f50eff8b88c2ea3d1a6cc4f96";
+    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-2004-Gold/20261104030651/Webex_ubuntu.7z";
+    sha256 = "8e70555ecfbdd7cce933da7dacc1800f4025a4f18ef181ade933a01af91c4f20";
   };
 
   nativeBuildInputs = [
