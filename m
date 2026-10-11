From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.tantivy: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:20 +0000
Message-ID: <572961.patch.fb5b77ef1fab@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/fb5b77ef1fab73d1d006cc31e48c09e9b691299c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tantivy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/tantivy/default.nix b/pkgs/development/python-modules/tantivy/default.nix
index d086ad2b5098..f16a190e7696 100644
--- a/pkgs/development/python-modules/tantivy/default.nix
+++ b/pkgs/development/python-modules/tantivy/default.nix
@@ -17,7 +17,6 @@ buildPythonPackage (finalAttrs: {
   pname = "tantivy";
   version = "0.26.2";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "quickwit-oss";
