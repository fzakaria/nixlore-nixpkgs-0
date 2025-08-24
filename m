From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymatreader: 1.0.0 -> 1.3.1.dev0
Date: Sun, 24 Aug 2025 12:02:05 +0000
Message-ID: <436450.patch.e2f1f8aab0e0@nixpkgs.nixlore.dev>
In-Reply-To: <436450@nixpkgs.nixlore.dev>
References: <436450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436450/commits/e2f1f8aab0e02f01b69e468d68bf1144dcfde858
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymatreader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymatreader/default.nix b/pkgs/development/python-modules/pymatreader/default.nix
index 2341733292a5..57d0e9430a86 100644
--- a/pkgs/development/python-modules/pymatreader/default.nix
+++ b/pkgs/development/python-modules/pymatreader/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pymatreader";
-  version = "1.0.0";
+  version = "1.3.1.dev0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "obob";
     repo = "pymatreader";
     tag = "v${version}";
-    hash = "sha256-cDEGEvBSj3gmjA+8aXULwuBVk09BLQbA91CNAxgtiLA=";
+    hash = "sha256-hUAWndp64tE5T5UT8EeZggowQ2/GPpB/E08XzffD4xQ=";
   };
 
   postPatch = ''
