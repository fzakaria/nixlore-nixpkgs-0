From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.textual-textarea: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:37 +0000
Message-ID: <572961.patch.3c05202b9500@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/3c05202b9500e80f407976198b9bdb30559d418d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual-textarea/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index 9eab850cb4dd..c1beb08d6c91 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage (finalAttrs: {
   pname = "textual-textarea";
   version = "0.18.5";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
