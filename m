From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.toktok-rs: 0.4.0 -> 0.5.0
Date: Thu, 19 Nov 2026 07:49:23 +0000
Message-ID: <590268.patch.c37dd3e7c6fc@nixpkgs.nixlore.dev>
In-Reply-To: <590268@nixpkgs.nixlore.dev>
References: <590268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590268/commits/c37dd3e7c6fcf4f1bfbdc7168d25b6403c758304
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/toktok-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/toktok-rs/default.nix b/pkgs/development/python-modules/toktok-rs/default.nix
index 531fdfe3d11a..89687d5bb90c 100644
--- a/pkgs/development/python-modules/toktok-rs/default.nix
+++ b/pkgs/development/python-modules/toktok-rs/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "toktok-rs";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vectorize-io";
     repo = "toktok";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WsxlfYyr+7Tr0tria/cLO956Pvuwqmcy1VOZtUkoSAM=";
+    hash = "sha256-ph1HwKeLY+5KKHq7d0m2PLuOhzQpA/0hae/9UbIt6Kw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-08fA8LMUe9ffVNdzXCEdrfTixKZGxb66LyWy+XLPvuU=";
+    hash = "sha256-wvOk93en7b456k9OIFxu/1XAwh2QT68xtRRYwk2jjwQ=";
   };
 
   build-system = [
