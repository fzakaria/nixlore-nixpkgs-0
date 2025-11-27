From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.dissect-cramfs: modernize
Date: Thu, 27 Nov 2025 00:25:34 +0000
Message-ID: <465437.patch.1e28cafea41e@nixpkgs.nixlore.dev>
In-Reply-To: <465437@nixpkgs.nixlore.dev>
References: <465437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465437/commits/1e28cafea41e466ba650a412fcf6d829ec564706
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-cramfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-cramfs/default.nix b/pkgs/development/python-modules/dissect-cramfs/default.nix
index 8dd6a8b93da8..9867389a8643 100644
--- a/pkgs/development/python-modules/dissect-cramfs/default.nix
+++ b/pkgs/development/python-modules/dissect-cramfs/default.nix
@@ -20,12 +20,12 @@ buildPythonPackage rec {
     hash = "sha256-hoH93iQwJ1m8RqrpSOtLCUCQOgT7llkAiqCsJUcNr84=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dissect-cstruct
     dissect-util
   ];
