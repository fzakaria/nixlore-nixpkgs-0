From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.midea-beautiful-air: 0.10.5 -> 0.10.7
Date: Wed, 05 Aug 2026 17:38:25 +0000
Message-ID: <549606.patch.710b779e9eea@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/710b779e9eeaa91649f681ee757c0c6b13fc4430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nbogojevic/midea-beautiful-air/compare/v0.10.5...v0.10.7

Changelog: https://github.com/nbogojevic/midea-beautiful-air/releases/tag/v0.10.7
---
 .../python-modules/midea-beautiful-air/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/midea-beautiful-air/default.nix b/pkgs/development/python-modules/midea-beautiful-air/default.nix
index c2edd1f5c6af..7e4cddd198d9 100644
--- a/pkgs/development/python-modules/midea-beautiful-air/default.nix
+++ b/pkgs/development/python-modules/midea-beautiful-air/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "midea-beautiful-air";
-  version = "0.10.5";
+  version = "0.10.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nbogojevic";
     repo = "midea-beautiful-air";
     tag = "v${version}";
-    hash = "sha256-786Q085bv8Zsm0c55I4XalRhEfwElRTJds5qnb0cWhk=";
+    hash = "sha256-9smuLzgJPO/GoYP8NqfY9Ky9q2E3/cjEQLtWHIx7BxI=";
   };
 
   build-system = [ setuptools ];
