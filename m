From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.anthropic: 0.59.0 -> 0.62.0
Date: Sun, 10 Aug 2025 09:01:14 +0000
Message-ID: <432466.patch.61ec962867d9@nixpkgs.nixlore.dev>
In-Reply-To: <432466@nixpkgs.nixlore.dev>
References: <432466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432466/commits/61ec962867d9b73f1d41a5c336a783a15a3e73fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anthropics/anthropic-sdk-python/compare/refs/tags/v0.59.0...refs/tags/v0.62.0

Changelog: https://github.com/anthropics/anthropic-sdk-python/releases/tag/v0.62.0
---
 pkgs/development/python-modules/anthropic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 00073ddaf14d..6259ce3314c2 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "anthropic";
-  version = "0.59.0";
+  version = "0.62.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${version}";
-    hash = "sha256-JUgJB0+9zfmj3asjn7FOozNB9STkKEvObbTP3KLDV+M=";
+    hash = "sha256-EVLSC6ClHnmGqMoefMXj3M4dh812ZN5t9nF3gfCLyCo=";
   };
 
   postPatch = ''
