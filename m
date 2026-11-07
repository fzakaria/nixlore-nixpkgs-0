From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.confuse: 2.3.0 -> 2.3.1
Date: Sat, 07 Nov 2026 15:33:24 +0000
Message-ID: <584538.patch.2e3af1d0af0f@nixpkgs.nixlore.dev>
In-Reply-To: <584538@nixpkgs.nixlore.dev>
References: <584538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584538/commits/2e3af1d0af0f64ef8f8433cf35af8d1bff3cf5bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/confuse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/confuse/default.nix b/pkgs/development/python-modules/confuse/default.nix
index 2bf23bf069fa..f4a919e9ccf2 100644
--- a/pkgs/development/python-modules/confuse/default.nix
+++ b/pkgs/development/python-modules/confuse/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "confuse";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beetbox";
     repo = "confuse";
     rev = "v${version}";
-    hash = "sha256-QUCW/h/aqcS4yrkPSStSt5txhe6Ihco5USFlY1/QQVo=";
+    hash = "sha256-u201eQZYxF7hFAYdIttjp6Q+I+TTXsI1/t62nchn4/Q=";
   };
 
   build-system = [
