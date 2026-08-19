From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ssdeep: add pkg-resources-backport
Date: Wed, 19 Aug 2026 14:10:51 +0000
Message-ID: <554317.patch.552fc1d41b28@nixpkgs.nixlore.dev>
In-Reply-To: <554317@nixpkgs.nixlore.dev>
References: <554317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554317/commits/552fc1d41b2830e10e2cd23571b5006536cfe8f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssdeep/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ssdeep/default.nix b/pkgs/development/python-modules/ssdeep/default.nix
index 6890c339e553..523292855ea1 100644
--- a/pkgs/development/python-modules/ssdeep/default.nix
+++ b/pkgs/development/python-modules/ssdeep/default.nix
@@ -4,6 +4,7 @@
   cffi,
   fetchFromGitHub,
   pytestCheckHook,
+  pkg-resources-backport,
   setuptools,
   six,
   ssdeep,
@@ -29,6 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     cffi
+    pkg-resources-backport
     six
   ];
 
