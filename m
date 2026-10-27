From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.asciitree: add changelog to meta
Date: Tue, 27 Oct 2026 10:25:54 +0000
Message-ID: <579615.patch.6910eade1036@nixpkgs.nixlore.dev>
In-Reply-To: <579615@nixpkgs.nixlore.dev>
References: <579615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579615/commits/6910eade1036072103d7137564786e4e855f7536
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asciitree/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asciitree/default.nix b/pkgs/development/python-modules/asciitree/default.nix
index b04d3b187036..029e372f2486 100644
--- a/pkgs/development/python-modules/asciitree/default.nix
+++ b/pkgs/development/python-modules/asciitree/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mbr";
     repo = "asciitree";
-    rev = version;
+    tag = version;
     hash = "sha256-67GWk6K2AyEyt5lzL0LMRnY+Uxtsig6ld2rNTvZe5ro=";
   };
 
@@ -25,6 +25,7 @@ buildPythonPackage rec {
   meta = {
     description = "Draws ASCII trees";
     homepage = "https://github.com/mbr/asciitree";
+    changelog = "https://github.com/mbr/asciitree/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
