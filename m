From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.toktok-rs: 0.3.0 -> 0.4.0
Date: Sat, 14 Nov 2026 18:01:19 +0000
Message-ID: <588289.patch.64062ad4f3f5@nixpkgs.nixlore.dev>
In-Reply-To: <588289@nixpkgs.nixlore.dev>
References: <588289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588289/commits/64062ad4f3f54ad5d50e6ea696490404f9948fa7
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/toktok-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/toktok-rs/default.nix b/pkgs/development/python-modules/toktok-rs/default.nix
index 49ed5bdc45eb..531fdfe3d11a 100644
--- a/pkgs/development/python-modules/toktok-rs/default.nix
+++ b/pkgs/development/python-modules/toktok-rs/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "toktok-rs";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vectorize-io";
     repo = "toktok";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cS04wh+Jh5/3ieGoif9R/1EKoQuWqIJtn39Mw0vIoiE=";
+    hash = "sha256-WsxlfYyr+7Tr0tria/cLO956Pvuwqmcy1VOZtUkoSAM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-2MXam95XcTOqBgaVZep/ewmqhV/vq3kMLBGj/4PogSc=";
+    hash = "sha256-08fA8LMUe9ffVNdzXCEdrfTixKZGxb66LyWy+XLPvuU=";
   };
 
   build-system = [
