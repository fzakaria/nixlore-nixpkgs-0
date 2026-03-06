From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.py-sr25519-bindings: 0.2.2 -> 0.2.3
Date: Fri, 06 Mar 2026 22:02:43 +0000
Message-ID: <497374.patch.d519bc95fa07@nixpkgs.nixlore.dev>
In-Reply-To: <497374@nixpkgs.nixlore.dev>
References: <497374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497374/commits/d519bc95fa07b80f75c5893b131e601291b55a45
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/JAMdotTech/py-sr25519/releases/tag/v0.2.3
Diff: https://github.com/JAMdotTech/py-sr25519/compare/v0.2.2...v0.2.3
---
 .../python-modules/py-sr25519-bindings/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
index c64251b41e50..042e5ec853f2 100644
--- a/pkgs/development/python-modules/py-sr25519-bindings/default.nix
+++ b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
@@ -11,19 +11,19 @@
 
 buildPythonPackage rec {
   pname = "py-sr25519-bindings";
-  version = "0.2.2";
+  version = "0.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "polkascan";
     repo = "py-sr25519-bindings";
-    rev = "9127501235bf291d7f14f00ec373d0a5000a32cb";
-    hash = "sha256-mxNmiFvMbV9WQhGNIQXxTkOcJHYs0vyOPM6Nd5367RE=";
+    tag = "v${version}";
+    hash = "sha256-lia0hA3EayeJN4hf1dE5ezuitknIIQirnWwVjGtdMoo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-OSnPGRZwuAzcvu80GgTXdc740SfhDIsXrQZq9a/BCdE=";
+    hash = "sha256-+6uutjGp+JzJ4cFZYdWUBLSKXvt6doW1oZkhnMhW9J0=";
   };
 
   nativeBuildInputs = with rustPlatform; [
