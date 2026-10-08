From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aubio-ledfx: 0.4.11 -> 0.4.12
Date: Thu, 08 Oct 2026 15:03:49 +0000
Message-ID: <571760.patch.406d4eeacaee@nixpkgs.nixlore.dev>
In-Reply-To: <571760@nixpkgs.nixlore.dev>
References: <571760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571760/commits/406d4eeacaee49b2feee5558b1b47ec25840049a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aubio-ledfx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aubio-ledfx/default.nix b/pkgs/development/python-modules/aubio-ledfx/default.nix
index 91a0842961f1..4e90fdbc49ec 100644
--- a/pkgs/development/python-modules/aubio-ledfx/default.nix
+++ b/pkgs/development/python-modules/aubio-ledfx/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aubio-ledfx";
-  version = "0.4.11";
+  version = "0.4.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LedFx";
     repo = "aubio-ledfx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ec6QiTj1AOza+ggJPl3EULNDB/rrpCDZW0HaSywy/4E=";
+    hash = "sha256-g/VdeoQSkq8FB3uWK0A+KME7OCmQTa4gjr7iGDwq0gU=";
   };
 
   build-system = [
