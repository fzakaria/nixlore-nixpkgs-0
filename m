From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.cymem: 2.0.14 -> 2.0.16
Date: Mon, 09 Nov 2026 02:31:25 +0000
Message-ID: <585231.patch.a0f1d20f8827@nixpkgs.nixlore.dev>
In-Reply-To: <585231@nixpkgs.nixlore.dev>
References: <585231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585231/commits/a0f1d20f8827bb799157cd234b867924e0b3b28c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/explosion/cymem/compare/release-v2.0.14...release-v2.0.16

Changelog: https://github.com/explosion/cymem/releases/tag/release-release-v2.0.16
---
 pkgs/development/python-modules/cymem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cymem/default.nix b/pkgs/development/python-modules/cymem/default.nix
index bb439d51db2e..275399be39d1 100644
--- a/pkgs/development/python-modules/cymem/default.nix
+++ b/pkgs/development/python-modules/cymem/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cymem";
-  version = "2.0.14";
+  version = "2.0.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "cymem";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-pb7AWkCOLfoH2kLNNwIxxHyGsxCpq72Qzid4aCYu9XM=";
+    hash = "sha256-lnk7r51HoY3Rw9o0A6pO6H0R1lqxQIC2dTJcCkiJrVM=";
   };
 
   build-system = [
