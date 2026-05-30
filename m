From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hdbscan: 0.8.41 -> 0.8.44
Date: Sat, 30 May 2026 23:13:47 +0000
Message-ID: <526159.patch.ad5020f54c78@nixpkgs.nixlore.dev>
In-Reply-To: <526159@nixpkgs.nixlore.dev>
References: <526159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526159/commits/ad5020f54c7877ce0286fcfe443be04af4933b97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hdbscan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
index 70c165ddfd95..c761c363461a 100644
--- a/pkgs/development/python-modules/hdbscan/default.nix
+++ b/pkgs/development/python-modules/hdbscan/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "hdbscan";
-  version = "0.8.41";
+  version = "0.8.44";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "scikit-learn-contrib";
     repo = "hdbscan";
     tag = "release-${version}";
-    hash = "sha256-4uwWoNkrdLB2KzDAksPupdgkIFBgTahzravOtu1WYws=";
+    hash = "sha256-mJz2CGiAgrz1M5w8XwCRjgQFBygQdVKyi2B8wFHWqGI=";
   };
 
   pythonRemoveDeps = [ "cython" ];
