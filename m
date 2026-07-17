From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pyca: use tag and hash in srcs
Date: Fri, 17 Jul 2026 23:39:12 +0000
Message-ID: <543086.patch.fdbbb4fee820@nixpkgs.nixlore.dev>
In-Reply-To: <543086@nixpkgs.nixlore.dev>
References: <543086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543086/commits/fdbbb4fee820232d4ae4af53fae1ada2d430fa80
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyca/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pyca/package.nix b/pkgs/by-name/py/pyca/package.nix
index 437acad0e965..1411b776c632 100644
--- a/pkgs/by-name/py/pyca/package.nix
+++ b/pkgs/by-name/py/pyca/package.nix
@@ -24,8 +24,8 @@ let
     src = fetchFromGitHub {
       owner = "opencast";
       repo = "pyCA";
-      rev = "v${version}";
-      sha256 = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
+      tag = "v${version}";
+      hash = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
     };
 
     npmDepsHash = "sha256-0U+semrNWTkNu3uQQkiJKZT1hB0/IfkL84G7/oP8XYY=";
@@ -59,8 +59,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "opencast";
     repo = "pyCA";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
