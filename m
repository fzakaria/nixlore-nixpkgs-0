From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioslimproto: 3.1.5 -> 3.1.7
Date: Fri, 06 Mar 2026 18:05:03 +0000
Message-ID: <497295.patch.aa58b6c4d1e9@nixpkgs.nixlore.dev>
In-Reply-To: <497295@nixpkgs.nixlore.dev>
References: <497295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497295/commits/aa58b6c4d1e96b3e6fc08cd5643719131f7d9367
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aioslimproto/compare/3.1.5...3.1.7

Changelog: https://github.com/home-assistant-libs/aioslimproto/releases/tag/3.1.7
---
 pkgs/development/python-modules/aioslimproto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioslimproto/default.nix b/pkgs/development/python-modules/aioslimproto/default.nix
index 3c8efb5eae08..4fa007c82f14 100644
--- a/pkgs/development/python-modules/aioslimproto/default.nix
+++ b/pkgs/development/python-modules/aioslimproto/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "aioslimproto";
-  version = "3.1.5";
+  version = "3.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioslimproto";
     tag = version;
-    hash = "sha256-A5BAMEtyyDoQzl+eRt4XMo1vOyyNZ2D+YLQ64xHfYkk=";
+    hash = "sha256-mbzc3Td9XkxDrtPeIbrZdxn8YLV6yjQ+KXgaRC1GdFc=";
   };
 
   postPatch = ''
