From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] pre-commit: remove toml dependency
Date: Sat, 29 Aug 2026 17:01:49 +0000
Message-ID: <557750.patch.90d809d0a3b1@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/90d809d0a3b15754bdd00a4e0176090850dc374d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was dropped in:
https://github.com/pre-commit/pre-commit/commit/e703982de45ac64492897b25fa4edbdb8da10e62
---
 pkgs/by-name/pr/pre-commit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 037dbbb344fb..af440a1c5990 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -51,7 +51,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     identify
     nodeenv
     pyyaml
-    toml
     virtualenv
   ];
 
