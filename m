From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weasel: 1.0.1 -> 1.1.0
Date: Wed, 09 Dec 2026 22:40:01 +0000
Message-ID: <600064.patch.522aed2fad98@nixpkgs.nixlore.dev>
In-Reply-To: <600064@nixpkgs.nixlore.dev>
References: <600064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600064/commits/522aed2fad98e81b5771b2b5eefc8b6afbf8c17d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/explosion/weasel/compare/release-v1.0.1...release-v1.1.0

Changelog: https://github.com/explosion/weasel/releases/tag/release-v1.1.0
---
 pkgs/development/python-modules/weasel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weasel/default.nix b/pkgs/development/python-modules/weasel/default.nix
index 8ab1d06a296a..fd0f7b37c1bb 100644
--- a/pkgs/development/python-modules/weasel/default.nix
+++ b/pkgs/development/python-modules/weasel/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "weasel";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "weasel";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-QDGPYu/6+Hdc45F9jH95taQsomzef1COXCGgeJBPx5M=";
+    hash = "sha256-TDlcl45vvS519UJCbwvOkTv4AV4wttt6lkLMw7aCWwE=";
   };
 
   build-system = [ setuptools ];
