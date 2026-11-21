From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.praw: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:09:30 +0000
Message-ID: <591501.patch.940e3e48126f@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/940e3e48126f5ad3ff2191896ed796463b9f569f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/praw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/praw/default.nix b/pkgs/development/python-modules/praw/default.nix
index 76660c93e5d1..6778a9558450 100644
--- a/pkgs/development/python-modules/praw/default.nix
+++ b/pkgs/development/python-modules/praw/default.nix
@@ -6,7 +6,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
-  flit-core,
+  flit-core_3,
   mock,
   prawcore,
   pytestCheckHook,
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   dependencies = [
     mock
