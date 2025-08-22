From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python313Packages.arrayqueues: remove disabled
Date: Fri, 22 Aug 2025 21:55:17 +0000
Message-ID: <435997.patch.6c42b1f98ee6@nixpkgs.nixlore.dev>
In-Reply-To: <435997@nixpkgs.nixlore.dev>
References: <435997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435997/commits/6c42b1f98ee6001a1957845a96f40ffd2298cfcc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arrayqueues/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/arrayqueues/default.nix b/pkgs/development/python-modules/arrayqueues/default.nix
index fc21ec2ee587..3313a0edaecf 100644
--- a/pkgs/development/python-modules/arrayqueues/default.nix
+++ b/pkgs/development/python-modules/arrayqueues/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy3k,
   numpy,
   setuptools,
 }:
@@ -11,7 +10,6 @@ buildPythonPackage rec {
   pname = "arrayqueues";
   version = "1.4.1";
   pyproject = true;
-  disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
