From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioshelly: 13.24.0 -> 13.24.2
Date: Thu, 30 Apr 2026 07:05:27 +0000
Message-ID: <514976.patch.35175700728e@nixpkgs.nixlore.dev>
In-Reply-To: <514976@nixpkgs.nixlore.dev>
References: <514976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514976/commits/35175700728e24544ca4b3483038e2d9e154d576
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aioshelly/compare/13.24.0...13.24.2

Changelog: https://github.com/home-assistant-libs/aioshelly/releases/tag/13.24.2
---
 pkgs/development/python-modules/aioshelly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index e98e68d5102f..9612467ddae3 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "aioshelly";
-  version = "13.24.0";
+  version = "13.24.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     tag = version;
-    hash = "sha256-yb6oZlrB3MBafKoga9vRrcixXlZeknVRsMztX4hV3PA=";
+    hash = "sha256-jG3WpfzjmdsSkqEQg5Uz5swyKEwYHYwNjnbRKuih9wY=";
   };
 
   build-system = [ setuptools ];
