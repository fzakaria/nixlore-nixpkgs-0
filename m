From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.html2pdf4doc: 0.0.35 -> 0.1.0
Date: Tue, 24 Nov 2026 08:52:54 +0000
Message-ID: <592491.patch.a484a1455665@nixpkgs.nixlore.dev>
In-Reply-To: <592491@nixpkgs.nixlore.dev>
References: <592491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592491/commits/a484a14556657dd24340d8460a764586d7d07abb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/html2pdf4doc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html2pdf4doc/default.nix b/pkgs/development/python-modules/html2pdf4doc/default.nix
index c212662a735f..7a833fa46b50 100644
--- a/pkgs/development/python-modules/html2pdf4doc/default.nix
+++ b/pkgs/development/python-modules/html2pdf4doc/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "html2pdf4doc";
-  version = "0.0.35";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "html2pdf4doc_python";
     tag = finalAttrs.version;
-    hash = "sha256-xq2j39OyBoQPQGpMn7xQiRGq8sBkrqqL8mCjEzSdLAA=";
+    hash = "sha256-Ck1ljzArEdtfZfXe0euHfSiAjOTliBwBzssesKjgpeg=";
   };
 
   build-system = [
