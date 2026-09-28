From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfaup-rs: 0.4.20 -> 0.4.22
Date: Mon, 28 Sep 2026 20:10:44 +0000
Message-ID: <568004.patch.d652b2511197@nixpkgs.nixlore.dev>
In-Reply-To: <568004@nixpkgs.nixlore.dev>
References: <568004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568004/commits/d652b251119753a051a01bd31d06efc89f13e5f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfaup-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyfaup-rs/default.nix b/pkgs/development/python-modules/pyfaup-rs/default.nix
index 71263ff30e43..44de71026773 100644
--- a/pkgs/development/python-modules/pyfaup-rs/default.nix
+++ b/pkgs/development/python-modules/pyfaup-rs/default.nix
@@ -8,19 +8,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfaup-rs";
-  version = "0.4.20";
+  version = "0.4.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "faup-rs";
     tag = "pyfaup-rs-v${finalAttrs.version}";
-    hash = "sha256-ZX2C6ozf+LH7uN4Nl3wP4fzysBeaVib49+W3QSckx7k=";
+    hash = "sha256-Ylggklaqwz9/Hv4OPSaaPGRVBEnMTXqffCT9+Q/iA9c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-U3fQXMOBsXyxEywatJUMdO9Hg2+m9QjX5Erj91no2V8=";
+    hash = "sha256-tFXKHQT+4T4HAJirrv7hWs9YQRTO9/xoZ6H/oaYPsSs=";
   };
 
   buildAndTestSubdir = "python";
