From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.stackit-objectstorage: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:41 +0000
Message-ID: <572961.patch.eace54174ac3@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/eace54174ac3039713d90a39d1d0ce9dc9696f85
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stackit-objectstorage/default.nix            | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-objectstorage/default.nix b/pkgs/development/python-modules/stackit-objectstorage/default.nix
index b989e85cefee..bd52ffc6806a 100644
--- a/pkgs/development/python-modules/stackit-objectstorage/default.nix
+++ b/pkgs/development/python-modules/stackit-objectstorage/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage (finalAttrs: {
   version = "1.5.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     pname = "stackit_objectstorage";
     inherit (finalAttrs) version;
