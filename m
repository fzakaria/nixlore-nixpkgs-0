From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python-mystrom: 2.4.0 -> 2.5.0
Date: Wed, 20 Aug 2025 10:27:43 +0000
Message-ID: <435221.patch.6ce915f047f7@nixpkgs.nixlore.dev>
In-Reply-To: <435221@nixpkgs.nixlore.dev>
References: <435221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435221/commits/6ce915f047f7faa8cc9154379b5101e4be910cfb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/python-mystrom/compare/2.4.0...2.5.0

Changelog: https://github.com/home-assistant-ecosystem/python-mystrom/releases/tag/2.5.0
---
 pkgs/development/python-modules/python-mystrom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-mystrom/default.nix b/pkgs/development/python-modules/python-mystrom/default.nix
index dc6ed950278b..3c5becf1a2c2 100644
--- a/pkgs/development/python-modules/python-mystrom/default.nix
+++ b/pkgs/development/python-modules/python-mystrom/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-mystrom";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-mystrom";
     tag = version;
-    hash = "sha256-zG1T+wC0GznNwP3fi8GKtY9Csq9hyX0vw+h7ARVPQFQ=";
+    hash = "sha256-G3LbaEF7e61woa1Y3J1OmR0krIfjk2t6nX13lil+4G0=";
   };
 
   build-system = [ poetry-core ];
