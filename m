From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geodatasets: 2026.5.1 -> 2026.10.0
Date: Sat, 31 Oct 2026 23:19:05 +0000
Message-ID: <581577.patch.3fcb0205b756@nixpkgs.nixlore.dev>
In-Reply-To: <581577@nixpkgs.nixlore.dev>
References: <581577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581577/commits/3fcb0205b756cc7d6152325e8c5152198a130793
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geodatasets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geodatasets/default.nix b/pkgs/development/python-modules/geodatasets/default.nix
index e1a7b806f089..d489f4508439 100644
--- a/pkgs/development/python-modules/geodatasets/default.nix
+++ b/pkgs/development/python-modules/geodatasets/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "geodatasets";
-  version = "2026.5.1";
+  version = "2026.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "geopandas";
     repo = "geodatasets";
     tag = version;
-    hash = "sha256-wKe5hDK0J3e+9PyMvH1dJWpNMC8Ct4u5ysJoi7/xw4k=";
+    hash = "sha256-Kh1Cvjlfq+GAPhYPjQCNt8mHJFeSrdUfg74NoSQm618=";
   };
 
   build-system = [ setuptools-scm ];
