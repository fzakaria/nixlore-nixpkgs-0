From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.certipy-ad: 5.0.3 -> 5.0.4
Date: Thu, 23 Oct 2025 20:23:27 +0000
Message-ID: <455019.patch.4d681d957694@nixpkgs.nixlore.dev>
In-Reply-To: <455019@nixpkgs.nixlore.dev>
References: <455019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455019/commits/4d681d957694a78d6c94014acbf40986d8af3797
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ly4k/Certipy/compare/5.0.3...5.0.4

Changelog: https://github.com/ly4k/Certipy/releases/tag/5.0.4
---
 pkgs/development/python-modules/certipy-ad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certipy-ad/default.nix b/pkgs/development/python-modules/certipy-ad/default.nix
index 671a40ed4ede..5162597fb21a 100644
--- a/pkgs/development/python-modules/certipy-ad/default.nix
+++ b/pkgs/development/python-modules/certipy-ad/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "certipy-ad";
-  version = "5.0.3";
+  version = "5.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ly4k";
     repo = "Certipy";
     tag = version;
-    hash = "sha256-rS2d7jYHzmb2x6wKJizKrkna2xKrTAGwpSANnmbU16I=";
+    hash = "sha256-5STwBpX+8EsgRYMEirvqEhu4oMDs4hf4lDge1ShpKf4=";
   };
 
   pythonRelaxDeps = [
