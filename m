From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arcam-fmj: 3.1.1 -> 3.1.2
Date: Wed, 18 Nov 2026 02:19:38 +0000
Message-ID: <589728.patch.a60e94beb7e8@nixpkgs.nixlore.dev>
In-Reply-To: <589728@nixpkgs.nixlore.dev>
References: <589728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589728/commits/a60e94beb7e8c3dccb475a9e9447a04251ac8b4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arcam-fmj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arcam-fmj/default.nix b/pkgs/development/python-modules/arcam-fmj/default.nix
index dea6a08205db..3c1024db52bc 100644
--- a/pkgs/development/python-modules/arcam-fmj/default.nix
+++ b/pkgs/development/python-modules/arcam-fmj/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "arcam-fmj";
-  version = "3.1.1";
+  version = "3.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "arcam_fmj";
     tag = version;
-    hash = "sha256-WQxa5ocs/+p8L7927nPqvOtPUiNd4DxYGbNwbhjsAu0=";
+    hash = "sha256-W03wTlUa/lf825nbrZjz9ykFWkAxhcW6RI/a/QOkNcw=";
   };
 
   build-system = [
