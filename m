From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.dvc: fix typo
Date: Sun, 30 Nov 2025 01:07:40 +0000
Message-ID: <466435.patch.90c3994f3aed@nixpkgs.nixlore.dev>
In-Reply-To: <466435@nixpkgs.nixlore.dev>
References: <466435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466435/commits/90c3994f3aedf41d668715de634ddd1967359187
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
