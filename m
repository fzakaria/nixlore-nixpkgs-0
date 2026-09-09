From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vizaio: 0.6.1 -> 0.7.0
Date: Wed, 09 Sep 2026 00:44:14 +0000
Message-ID: <561468.patch.f9d18a353476@nixpkgs.nixlore.dev>
In-Reply-To: <561468@nixpkgs.nixlore.dev>
References: <561468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561468/commits/f9d18a3534763743a7388fd6d91cfb908d0b3a3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vizaio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vizaio/default.nix b/pkgs/development/python-modules/vizaio/default.nix
index b00960091256..730f8eb22e9a 100644
--- a/pkgs/development/python-modules/vizaio/default.nix
+++ b/pkgs/development/python-modules/vizaio/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vizaio";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "raman325";
     repo = "vizaio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u0ZHSHzkGna9ajmV7V3n8YKPuI598acnXhIEBXvnU2I=";
+    hash = "sha256-sExJiGM6gdeDE8qYJXsQ1Mnzx+/Iw6Iav2lSoctGlHE=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
