From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.gcsfs: 2026.1.0 -> 2026.3.0
Date: Fri, 27 Mar 2026 18:40:47 +0000
Message-ID: <504196.patch.e8f9e2b8f592@nixpkgs.nixlore.dev>
In-Reply-To: <504196@nixpkgs.nixlore.dev>
References: <504196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504196/commits/e8f9e2b8f592162db6ad3712947a4a34c00d15ed
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fsspec/gcsfs/compare/2026.1.0...2026.3.0

Changelog: https://github.com/fsspec/gcsfs/raw/2026.3.0/docs/source/changelog.rst
---
 pkgs/development/python-modules/gcsfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
index 0f2ba6274676..dec83f811bf6 100644
--- a/pkgs/development/python-modules/gcsfs/default.nix
+++ b/pkgs/development/python-modules/gcsfs/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "gcsfs";
-  version = "2026.1.0";
+  version = "2026.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fsspec";
     repo = "gcsfs";
     tag = version;
-    hash = "sha256-WAHRaLsb6znzfuTOtulDhI0rQOOmmcgv9UEEMujPgkE=";
+    hash = "sha256-eTIAGPin7Ej+aar5ZXATeYfqQJrGnyWfUdBIfq5eq/c=";
   };
 
   build-system = [
