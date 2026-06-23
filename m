From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyannote-audio: 4.0.4 -> 4.0.5
Date: Tue, 23 Jun 2026 18:49:29 +0000
Message-ID: <534695.patch.f8a03bd0a319@nixpkgs.nixlore.dev>
In-Reply-To: <534695@nixpkgs.nixlore.dev>
References: <534695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534695/commits/f8a03bd0a319ac4c871dc646aa19906bcb15e7da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyannote-audio/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-audio/default.nix b/pkgs/development/python-modules/pyannote-audio/default.nix
index 547e58cec1a4..28ea6c86ced6 100644
--- a/pkgs/development/python-modules/pyannote-audio/default.nix
+++ b/pkgs/development/python-modules/pyannote-audio/default.nix
@@ -44,15 +44,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyannote-audio";
-  version = "4.0.4";
+  version = "4.0.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pyannote";
     repo = "pyannote-audio";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-mns5ooODnJBTfFlM4b0GOoWqeTeD2CEhMikby6WdIM4=";
+    hash = "sha256-Wz4sJZhcc4KSwn6WeAZVDdOFL2Nc19BhoRovw8CwR38=";
   };
 
   build-system = [
