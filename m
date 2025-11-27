From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gi-docgen: remove toml from pythonPath
Date: Thu, 27 Nov 2025 20:24:45 +0000
Message-ID: <465730.patch.8e19f90085c6@nixpkgs.nixlore.dev>
In-Reply-To: <465730@nixpkgs.nixlore.dev>
References: <465730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465730/commits/8e19f90085c6e6bf516aeba41f253ff50a0b900c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gi-docgen/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gi-docgen/package.nix b/pkgs/by-name/gi/gi-docgen/package.nix
index 9e04c3425914..d51dabf7edda 100644
--- a/pkgs/by-name/gi/gi-docgen/package.nix
+++ b/pkgs/by-name/gi/gi-docgen/package.nix
@@ -33,7 +33,6 @@ python3.pkgs.buildPythonApplication rec {
     markupsafe
     packaging
     pygments
-    toml # remove once python311 is the default
     typogrify
   ];
 
