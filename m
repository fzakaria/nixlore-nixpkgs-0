From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlabform: 6.3.3 -> 6.3.5
Date: Tue, 01 Dec 2026 03:27:17 +0000
Message-ID: <595925.patch.2d1a3abc7a63@nixpkgs.nixlore.dev>
In-Reply-To: <595925@nixpkgs.nixlore.dev>
References: <595925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595925/commits/2d1a3abc7a639aa94514bd4a94f69109bf806c66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlabform/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlabform/package.nix b/pkgs/by-name/gi/gitlabform/package.nix
index 0bdbb3203ff3..6b28e6c9e663 100644
--- a/pkgs/by-name/gi/gitlabform/package.nix
+++ b/pkgs/by-name/gi/gitlabform/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gitlabform";
-  version = "6.3.3";
+  version = "6.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gitlabform";
     repo = "gitlabform";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AJSaS8YjXJvU0OmkhGJg0gqBHdovthSmDTtrLmjq5og=";
+    hash = "sha256-kgCzpL1OvDMKyfYf/x3svpsL4ZjSs6sB+uiI7oRp1CM=";
   };
 
   postPatch = ''
