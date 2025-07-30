From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uproot: 5.6.3 -> 5.6.4
Date: Wed, 30 Jul 2025 21:18:48 +0000
Message-ID: <429680.patch.bad5ef5cbda0@nixpkgs.nixlore.dev>
In-Reply-To: <429680@nixpkgs.nixlore.dev>
References: <429680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429680/commits/bad5ef5cbda07b7a56dd061d0f904e8564d67c92
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/uproot5/compare/refs/tags/v5.6.3...refs/tags/v5.6.4

Changelog: https://github.com/scikit-hep/uproot5/releases/tag/v5.6.4
---
 pkgs/development/python-modules/uproot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
index b182e99bb5fd..497167201a1c 100644
--- a/pkgs/development/python-modules/uproot/default.nix
+++ b/pkgs/development/python-modules/uproot/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "uproot";
-  version = "5.6.3";
+  version = "5.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "uproot5";
     tag = "v${version}";
-    hash = "sha256-B23LLc0GI1eeKn8eZLaDqeNHMQfvv52hSdgX/wv5OaE=";
+    hash = "sha256-2F2uatdrZd5p6baYuGj24EmUv045Jk3Pp76Zv6eH5yg=";
   };
 
   build-system = [
