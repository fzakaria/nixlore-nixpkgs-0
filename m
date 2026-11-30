From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] benchexec: 3.36 -> 3.37
Date: Mon, 30 Nov 2026 05:13:38 +0000
Message-ID: <595385.patch.3fdcadade53d@nixpkgs.nixlore.dev>
In-Reply-To: <595385@nixpkgs.nixlore.dev>
References: <595385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595385/commits/3fdcadade53d97e1dd66d9671d955bae7fc329ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/benchexec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/benchexec/package.nix b/pkgs/by-name/be/benchexec/package.nix
index 7e065d049cc9..cd6a6799315d 100644
--- a/pkgs/by-name/be/benchexec/package.nix
+++ b/pkgs/by-name/be/benchexec/package.nix
@@ -10,14 +10,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "benchexec";
-  version = "3.36";
+  version = "3.37";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sosy-lab";
     repo = "benchexec";
     tag = finalAttrs.version;
-    hash = "sha256-kERXR33GZbPBVQONAy6800mrddtsl3epq7/Enay1RAE=";
+    hash = "sha256-tJEIRfrC9vnYxju/QXaPOkz+Au/+SJ6SdsztWWQtq/A=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
