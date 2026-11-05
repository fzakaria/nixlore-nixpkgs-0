From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohue: 4.9.0 -> 4.9.1
Date: Thu, 05 Nov 2026 08:54:03 +0000
Message-ID: <583523.patch.4fbb71935244@nixpkgs.nixlore.dev>
In-Reply-To: <583523@nixpkgs.nixlore.dev>
References: <583523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583523/commits/4fbb7193524489786f3c0671e89500eb38911124
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aiohue/compare/4.9.0...4.9.1

Changelog: https://github.com/home-assistant-libs/aiohue/releases/tag/4.9.1
---
 pkgs/development/python-modules/aiohue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohue/default.nix b/pkgs/development/python-modules/aiohue/default.nix
index 911d0d182b78..b280979d807d 100644
--- a/pkgs/development/python-modules/aiohue/default.nix
+++ b/pkgs/development/python-modules/aiohue/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohue";
-  version = "4.9.0";
+  version = "4.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiohue";
     tag = finalAttrs.version;
-    hash = "sha256-AZQzt/JoCvGtz4AR7afI4k1BFrYjmq5Vp+NFbxzED9c=";
+    hash = "sha256-Icy8LXOPOYM/32jfSlCWrBRTwu7dEusCPSB6SOHGp0c=";
   };
 
   postPatch = ''
