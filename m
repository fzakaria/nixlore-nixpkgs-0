From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/52] pyspread: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:40 +0000
Message-ID: <564645.patch.c633159e7df9@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/c633159e7df964077e25ff1308d78c6916146bc4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyspread/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/py/pyspread/package.nix b/pkgs/by-name/py/pyspread/package.nix
index ea2b080a080b..4f4a84c15157 100644
--- a/pkgs/by-name/py/pyspread/package.nix
+++ b/pkgs/by-name/py/pyspread/package.nix
@@ -51,8 +51,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     #pycel # compile Excel spreadsheets to Python code
   ];
 
-  strictDeps = true;
-
   doCheck = true;
   pythonImportsCheck = [ "pyspread" ];
 
