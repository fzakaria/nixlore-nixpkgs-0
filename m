From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/42] python3Packages.pcre2-py: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:52 +0000
Message-ID: <597089.patch.14d448796d63@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/14d448796d634eec21de1ec8dd8e5ffbce6ba69a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pcre2-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pcre2-py/default.nix b/pkgs/development/python-modules/pcre2-py/default.nix
index 2aa396f8d5f2..843d7bf19421 100644
--- a/pkgs/development/python-modules/pcre2-py/default.nix
+++ b/pkgs/development/python-modules/pcre2-py/default.nix
@@ -11,7 +11,7 @@
   haskellPackages,
   lib,
   libedit,
-  libz,
+  zlib,
   pcre2,
   scikit-build,
   setuptools,
@@ -60,7 +60,7 @@ buildPythonPackage rec {
     bzip2
     editline
     libedit
-    libz
+    zlib
     pcre2
     readline
     requests
