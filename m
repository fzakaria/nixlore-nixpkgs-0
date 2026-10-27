From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: 46.8.0.35631 -> 46.10.0.36042
Date: Tue, 27 Oct 2026 06:32:51 +0000
Message-ID: <579558.patch.db7b5ee7d575@nixpkgs.nixlore.dev>
In-Reply-To: <579558@nixpkgs.nixlore.dev>
References: <579558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579558/commits/db7b5ee7d5758eb9e58abc0bbbc1ebebab128693
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index cf8566695f3b..f2275b74bb01 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -58,11 +58,11 @@
 
 stdenv.mkDerivation rec {
   pname = "webex";
-  version = "46.8.0.35631";
+  version = "46.10.0.36042";
 
   src = fetchurl {
-    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-2004-Gold/20260810210901/Webex_ubuntu.7z";
-    sha256 = "7e61e7e1278bc37290f8460a8712d92efbd4a48549030d6dc166bf7b00bee3c7";
+    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-2004-Gold/20261012153959/Webex_ubuntu.7z";
+    sha256 = "767e18038826c2c8a7fb3ef99e397f4dbfd3797f50eff8b88c2ea3d1a6cc4f96";
   };
 
   nativeBuildInputs = [
