From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/59] python3Packages.cppimport: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:31 +0000
Message-ID: <584769.patch.dc1703d00eff@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/dc1703d00eff57b734fc97376c6a2b7905e3a62d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cppimport/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/cppimport/default.nix b/pkgs/development/python-modules/cppimport/default.nix
index 9b5db38adbd0..f45c36cbb9f9 100644
--- a/pkgs/development/python-modules/cppimport/default.nix
+++ b/pkgs/development/python-modules/cppimport/default.nix
@@ -20,7 +20,6 @@ buildPythonPackage (finalAttrs: {
   pname = "cppimport";
   version = "26.04.17";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tbenthompson";
