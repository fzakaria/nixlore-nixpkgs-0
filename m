From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.tensorstore: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:28 +0000
Message-ID: <572961.patch.614a6140d85f@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/614a6140d85fd127613bbe51d44e683bc8fd553c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorstore/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorstore/default.nix b/pkgs/development/python-modules/tensorstore/default.nix
index 6f4d3a752a53..db4332bd3cc8 100644
--- a/pkgs/development/python-modules/tensorstore/default.nix
+++ b/pkgs/development/python-modules/tensorstore/default.nix
@@ -35,7 +35,6 @@ buildPythonPackage (finalAttrs: {
   pname = "tensorstore";
   version = "0.1.84";
   format = "wheel";
-  __structuredAttrs = true;
 
   # The source build involves some wonky Bazel stuff.
   src = fetchPypi {
