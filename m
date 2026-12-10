From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] benchexec: 3.37 -> 3.38
Date: Thu, 10 Dec 2026 06:45:16 +0000
Message-ID: <600189.patch.4e992f359ec6@nixpkgs.nixlore.dev>
In-Reply-To: <600189@nixpkgs.nixlore.dev>
References: <600189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600189/commits/4e992f359ec6bce0696900945cde2dca66827f0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/benchexec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/benchexec/package.nix b/pkgs/by-name/be/benchexec/package.nix
index cd6a6799315d..d5a6eb17e6d3 100644
--- a/pkgs/by-name/be/benchexec/package.nix
+++ b/pkgs/by-name/be/benchexec/package.nix
@@ -10,14 +10,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "benchexec";
-  version = "3.37";
+  version = "3.38";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sosy-lab";
     repo = "benchexec";
     tag = finalAttrs.version;
-    hash = "sha256-tJEIRfrC9vnYxju/QXaPOkz+Au/+SJ6SdsztWWQtq/A=";
+    hash = "sha256-3TB8na29HSIPEkXKlBPWxr4lbnty8yM2mxdRB9TEOwI=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
