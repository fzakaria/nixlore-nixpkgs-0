From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] pretalx.plugins.venueless: 1.5.0 -> 1.7.0
Date: Thu, 04 Dec 2025 01:08:26 +0000
Message-ID: <467674.patch.99d6d4bd373a@nixpkgs.nixlore.dev>
In-Reply-To: <467674@nixpkgs.nixlore.dev>
References: <467674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467674/commits/99d6d4bd373a21023095c0320b813d654f09cc7c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretalx/pretalx-venueless/compare/v1.5.0...v1.7.0
(cherry picked from commit 209726320bd8a2da826efc3b747044b33ae53920)
---
 pkgs/by-name/pr/pretalx/plugins/venueless.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/plugins/venueless.nix b/pkgs/by-name/pr/pretalx/plugins/venueless.nix
index 7c138f07f651..65e8ab7d00b6 100644
--- a/pkgs/by-name/pr/pretalx/plugins/venueless.nix
+++ b/pkgs/by-name/pr/pretalx/plugins/venueless.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pretalx-venueless";
-  version = "1.5.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx-venueless";
     rev = "v${version}";
-    hash = "sha256-1YWkyTaImnlGXZWrborvJrx8zc1FOZD/ugOik7S+fC8=";
+    hash = "sha256-oV7J5ndhrhrI5UXTDexLMRo7Gud4SyppCKhoUtom54E=";
   };
 
   nativeBuildInputs = [ gettext ];
