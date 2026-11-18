From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] benchexec: 3.35 -> 3.36
Date: Wed, 18 Nov 2026 23:45:42 +0000
Message-ID: <590159.patch.ca52ff4a3b58@nixpkgs.nixlore.dev>
In-Reply-To: <590159@nixpkgs.nixlore.dev>
References: <590159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590159/commits/ca52ff4a3b580515f4581ec5471d58dbe2d575a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/benchexec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/benchexec/package.nix b/pkgs/by-name/be/benchexec/package.nix
index 8d2e432bf53a..7e065d049cc9 100644
--- a/pkgs/by-name/be/benchexec/package.nix
+++ b/pkgs/by-name/be/benchexec/package.nix
@@ -10,14 +10,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "benchexec";
-  version = "3.35";
+  version = "3.36";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sosy-lab";
     repo = "benchexec";
     tag = finalAttrs.version;
-    hash = "sha256-qYBSpDZqKBPiGkftjTVxVah+eS8NaAt9q0UEaara+iE=";
+    hash = "sha256-kERXR33GZbPBVQONAy6800mrddtsl3epq7/Enay1RAE=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
