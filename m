From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bundlewrap: 4.24.0 -> 5.0.0
Date: Tue, 24 Feb 2026 17:53:22 +0000
Message-ID: <493734.patch.bcb80c9de681@nixpkgs.nixlore.dev>
In-Reply-To: <493734@nixpkgs.nixlore.dev>
References: <493734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493734/commits/bcb80c9de6811c1d58f79e7c80c4bff69c2b17d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bundlewrap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
index 14b3f5ab212e..ca4fdaf2d785 100644
--- a/pkgs/development/python-modules/bundlewrap/default.nix
+++ b/pkgs/development/python-modules/bundlewrap/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bundlewrap";
-  version = "4.24.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bundlewrap";
     repo = "bundlewrap";
     tag = finalAttrs.version;
-    hash = "sha256-ayLceqYZC4cNuz9C6v2+W2TuiGWQeLMssbvwZ0N0n78=";
+    hash = "sha256-mYoOb85st0zYd6jKi9Ug41sjYgYt9moaHaTUrYwNT2g=";
   };
 
   build-system = [ setuptools ];
