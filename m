From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xcffib: 1.12.0 -> 1.14.0
Date: Fri, 30 Oct 2026 18:13:22 +0000
Message-ID: <581065.patch.ec67f3e9f765@nixpkgs.nixlore.dev>
In-Reply-To: <581065@nixpkgs.nixlore.dev>
References: <581065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581065/commits/ec67f3e9f7655b6876bc06c399046ca35890b117
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xcffib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xcffib/default.nix b/pkgs/development/python-modules/xcffib/default.nix
index ef40831c9516..85fe698aec45 100644
--- a/pkgs/development/python-modules/xcffib/default.nix
+++ b/pkgs/development/python-modules/xcffib/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "xcffib";
-  version = "1.12.0";
+  version = "1.14.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Q0Ut5QnBJk1bzqS8Alyhv2gnLSQO8m0zQLRuEfY9PUo=";
+    hash = "sha256-GsMtBRp2kbKSLnlg8E5CF2JsGXQsO3ihLLeO2j5uqXc=";
   };
 
   postPatch = ''
