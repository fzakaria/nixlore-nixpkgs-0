From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bump-my-version: 1.8.4 -> 1.8.7
Date: Mon, 07 Dec 2026 02:37:29 +0000
Message-ID: <598563.patch.c15fb2d3b867@nixpkgs.nixlore.dev>
In-Reply-To: <598563@nixpkgs.nixlore.dev>
References: <598563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598563/commits/c15fb2d3b867c137d637f98ef57452b3069ef523
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bump-my-version/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
index 1cd84b2102eb..0413bd021f42 100644
--- a/pkgs/development/python-modules/bump-my-version/default.nix
+++ b/pkgs/development/python-modules/bump-my-version/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "bump-my-version";
-  version = "1.8.4";
+  version = "1.8.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "callowayproject";
     repo = "bump-my-version";
     tag = version;
-    hash = "sha256-AmnVuLtW1XEAItHlQK9umY1rYpK2B4TUJEZanBp2SSc=";
+    hash = "sha256-UVOHtxtvgXZljHGDY6R9U+0Eol5TYY+9tCCc81Ut4Mg=";
   };
 
   build-system = [
