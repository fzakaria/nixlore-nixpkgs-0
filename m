From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastnumbers: 5.1.1 -> 5.2.0
Date: Sat, 07 Nov 2026 17:37:11 +0000
Message-ID: <584596.patch.bb59e24f381a@nixpkgs.nixlore.dev>
In-Reply-To: <584596@nixpkgs.nixlore.dev>
References: <584596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584596/commits/bb59e24f381a9b865d66c6c6223bcfc7ad25467e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SethMMorton/fastnumbers/compare/5.1.1...5.2.0

Changelog: https://github.com/SethMMorton/fastnumbers/blob/5.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/fastnumbers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastnumbers/default.nix b/pkgs/development/python-modules/fastnumbers/default.nix
index af07d5fea685..b8aab53430f9 100644
--- a/pkgs/development/python-modules/fastnumbers/default.nix
+++ b/pkgs/development/python-modules/fastnumbers/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "fastnumbers";
-  version = "5.1.1";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SethMMorton";
     repo = "fastnumbers";
     tag = version;
-    hash = "sha256-7UjUkZPGsrtdQhgisI5IA37WvgGGiEXsey9NhATy064=";
+    hash = "sha256-/fSi53b6mO+L31ThkuaLbgVndwzMWEGTmBU9zeuFJvA=";
   };
 
   build-system = [
