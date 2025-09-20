From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.sat-tmp: Disable checkPhase
Date: Sat, 20 Sep 2025 19:27:10 +0000
Message-ID: <444745.patch.80c453ef3cc7@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745/commits/80c453ef3cc7703b9d6e806b7c39c33e3ea8fe65
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing to check, just like the comment in the derivation said.
---
 pkgs/development/python-modules/sat-tmp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/sat-tmp/default.nix b/pkgs/development/python-modules/sat-tmp/default.nix
index f055189c2ea9..569a8d042cf1 100644
--- a/pkgs/development/python-modules/sat-tmp/default.nix
+++ b/pkgs/development/python-modules/sat-tmp/default.nix
@@ -29,6 +29,7 @@ buildPythonPackage rec {
   ];
 
   # no pytest tests exist
+  doCheck = false;
 
   meta = {
     description = "Libervia temporary third party patches";
