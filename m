From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.textstat: enable __structuredAttrs
Date: Sun, 26 Jul 2026 11:28:40 +0000
Message-ID: <545920.patch.c9119d55788d@nixpkgs.nixlore.dev>
In-Reply-To: <545920@nixpkgs.nixlore.dev>
References: <545920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545920/commits/c9119d55788dd35ac1c6adaafba4fd17c84b2f7b
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textstat/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/textstat/default.nix b/pkgs/development/python-modules/textstat/default.nix
index 2418ce57abc5..8d3a53e9f83c 100644
--- a/pkgs/development/python-modules/textstat/default.nix
+++ b/pkgs/development/python-modules/textstat/default.nix
@@ -12,6 +12,8 @@ buildPythonPackage (finalAttrs: {
   pname = "textstat";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "textstat";
     repo = "textstat";
