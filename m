From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.anthropic: 0.75.0 -> 0.78.0
Date: Thu, 05 Feb 2026 23:28:35 +0000
Message-ID: <487464.patch.39e7237467fb@nixpkgs.nixlore.dev>
In-Reply-To: <487464@nixpkgs.nixlore.dev>
References: <487464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487464/commits/39e7237467fb0307fcb571eb8b28a329ade8f2a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/anthropic-sdk-python/compare/v0.75.0...v0.78.0

Changelog: https://github.com/anthropics/anthropic-sdk-python/releases/tag/v0.78.0
---
 pkgs/development/python-modules/anthropic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 6c1ed7d2b848..2544d1fbc39c 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage rec {
   pname = "anthropic";
-  version = "0.75.0";
+  version = "0.78.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${version}";
-    hash = "sha256-wwaH9/o7qr8eXKvmKpj+/ubOdDydcXId/qiA6dXpd2I=";
+    hash = "sha256-IN+vlP10KxkuzTgGRKr2k7hBnGTGFWdsW9ams6W+7Ak=";
   };
 
   postPatch = ''
