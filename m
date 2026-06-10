From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.splitzip: remove optional-dependencies.dev
Date: Wed, 10 Jun 2026 18:27:03 +0000
Message-ID: <530460.patch.dd269f5023fd@nixpkgs.nixlore.dev>
In-Reply-To: <530460@nixpkgs.nixlore.dev>
References: <530460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530460/commits/dd269f5023fd779461a2b9d38a73295e2fc835c2
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/splitzip/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/splitzip/default.nix b/pkgs/development/python-modules/splitzip/default.nix
index 4361f3a449e2..5b432edd0ac8 100644
--- a/pkgs/development/python-modules/splitzip/default.nix
+++ b/pkgs/development/python-modules/splitzip/default.nix
@@ -30,14 +30,6 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
-  optional-dependencies = {
-    dev = [
-      mypy
-      pytest
-      pytest-cov
-      ruff
-    ];
-  };
 
   postPatch = ''
     # See upstream issue https://github.com/twwat/splitzip/issues/1
