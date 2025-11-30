From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.dvc: fix typo
Date: Sun, 30 Nov 2025 10:28:27 +0000
Message-ID: <466521.patch.72efb17fcbec@nixpkgs.nixlore.dev>
In-Reply-To: <466521@nixpkgs.nixlore.dev>
References: <466521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466521/commits/72efb17fcbec9c43d329c14316abcc2883bdec6f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90c3994f3aedf41d668715de634ddd1967359187)
---
 pkgs/development/python-modules/dvc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dvc/default.nix b/pkgs/development/python-modules/dvc/default.nix
index 9e712098f037..016d8dee79b6 100644
--- a/pkgs/development/python-modules/dvc/default.nix
+++ b/pkgs/development/python-modules/dvc/default.nix
@@ -86,7 +86,7 @@ buildPythonPackage rec {
     substituteInPlace dvc/analytics.py \
       --replace-fail 'enabled = not os.getenv(DVC_NO_ANALYTICS)' 'enabled = False'
     substituteInPlace dvc/daemon.py \
-      --subst-var-by dvc "$out/bin/dcv"
+      --subst-var-by dvc "$out/bin/dvc"
   '';
 
   build-system = [ setuptools-scm ];
