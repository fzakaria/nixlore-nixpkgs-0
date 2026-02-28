From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python3Packages.seekpath: move LC_ALL into env for structuredAttrs
Date: Sat, 28 Feb 2026 12:52:21 +0000
Message-ID: <495189.patch.bdb30919ce91@nixpkgs.nixlore.dev>
In-Reply-To: <495189@nixpkgs.nixlore.dev>
References: <495189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495189/commits/bdb30919ce91c140d822392818d04dbd5bfa006a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/seekpath/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/seekpath/default.nix b/pkgs/development/python-modules/seekpath/default.nix
index b2909dea51df..0c06dd06c405 100644
--- a/pkgs/development/python-modules/seekpath/default.nix
+++ b/pkgs/development/python-modules/seekpath/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     hash = "sha256-mrutQCSSiiLPt0KEohZeYcQ8aw2Jhy02bEvn6Of8w6U=";
   };
 
-  LC_ALL = "en_US.utf-8";
+  env.LC_ALL = "en_US.utf-8";
 
   build-system = [ setuptools ];
 
