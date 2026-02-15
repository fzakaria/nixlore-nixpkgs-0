From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] md-tangle: 1.4.4 -> 2.1.2
Date: Sun, 15 Feb 2026 03:00:01 +0000
Message-ID: <490555.patch.cda417bef6f0@nixpkgs.nixlore.dev>
In-Reply-To: <490555@nixpkgs.nixlore.dev>
References: <490555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490555/commits/cda417bef6f0171eb37a637fb464a18cf2c2b70a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/md-tangle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/md-tangle/package.nix b/pkgs/by-name/md/md-tangle/package.nix
index 98e687ce3563..207b22a8ac84 100644
--- a/pkgs/by-name/md/md-tangle/package.nix
+++ b/pkgs/by-name/md/md-tangle/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonPackage rec {
   pname = "md-tangle";
-  version = "1.4.4";
+  version = "2.1.2";
   pyproject = true;
 
   # By some strange reason, fetchPypi fails miserably
@@ -14,7 +14,7 @@ python3.pkgs.buildPythonPackage rec {
     owner = "joakimmj";
     repo = "md-tangle";
     tag = "v${version}";
-    hash = "sha256-PkOKSsyY8uwS4mhl0lB+KGeUvXfEc7PUDHZapHMYv4c=";
+    hash = "sha256-3lHPYfIXfS/iilY2ZW/EOKiI1hkRWaDoqbxSmntsZNo=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
