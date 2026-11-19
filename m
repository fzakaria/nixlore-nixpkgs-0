From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] md-tangle: 2.1.2 -> 2.2.0
Date: Thu, 19 Nov 2026 05:31:12 +0000
Message-ID: <590230.patch.10a32cb7f454@nixpkgs.nixlore.dev>
In-Reply-To: <590230@nixpkgs.nixlore.dev>
References: <590230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590230/commits/10a32cb7f454831cb7263a5e19fbbb50794994c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/md-tangle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/md-tangle/package.nix b/pkgs/by-name/md/md-tangle/package.nix
index 207b22a8ac84..c9e5b13e1834 100644
--- a/pkgs/by-name/md/md-tangle/package.nix
+++ b/pkgs/by-name/md/md-tangle/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonPackage rec {
   pname = "md-tangle";
-  version = "2.1.2";
+  version = "2.2.0";
   pyproject = true;
 
   # By some strange reason, fetchPypi fails miserably
@@ -14,7 +14,7 @@ python3.pkgs.buildPythonPackage rec {
     owner = "joakimmj";
     repo = "md-tangle";
     tag = "v${version}";
-    hash = "sha256-3lHPYfIXfS/iilY2ZW/EOKiI1hkRWaDoqbxSmntsZNo=";
+    hash = "sha256-fkDr2dyDiZkufqIfmli7OmoZ7ZoYcdmOy1juftEBL7A=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
