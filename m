From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3.pkgs.beets: remove unused fetchpatch argument
Date: Sun, 01 Mar 2026 20:56:22 +0000
Message-ID: <495609.patch.720fa66f86a2@nixpkgs.nixlore.dev>
In-Reply-To: <495609@nixpkgs.nixlore.dev>
References: <495609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495609/commits/720fa66f86a2a417bcf0991018b758a931d73f94
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beets/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 9399a4d7150e..328a2ccd7c19 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -29,7 +29,6 @@
   buildPythonPackage,
   pythonAtLeast,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   poetry-core,
