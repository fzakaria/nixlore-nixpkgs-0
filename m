From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.tinyhtml: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:48 +0000
Message-ID: <572961.patch.9937ceb16247@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/9937ceb162477d7cd02e907405b985bde0cd5dad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinyhtml/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinyhtml/default.nix b/pkgs/development/python-modules/tinyhtml/default.nix
index 1b41c1802129..21f024e2fe13 100644
--- a/pkgs/development/python-modules/tinyhtml/default.nix
+++ b/pkgs/development/python-modules/tinyhtml/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage (finalAttrs: {
   version = "1.3.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "niklasf";
     repo = "python-tinyhtml";
