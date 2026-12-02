From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jello: 1.6.1 -> 2.0.0
Date: Wed, 02 Dec 2026 12:43:38 +0000
Message-ID: <596586.patch.ddfd7c7de440@nixpkgs.nixlore.dev>
In-Reply-To: <596586@nixpkgs.nixlore.dev>
References: <596586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596586/commits/ddfd7c7de440bcf4e6155d1a706b373f36f1e37b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jello/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jello/default.nix b/pkgs/development/python-modules/jello/default.nix
index cb60641b6465..94be2fe90c27 100644
--- a/pkgs/development/python-modules/jello/default.nix
+++ b/pkgs/development/python-modules/jello/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "jello";
-  version = "1.6.1";
+  version = "2.0.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kellyjonbrazil";
     repo = "jello";
     tag = "v${version}";
-    hash = "sha256-RAQ04R1zDL9hk1q19GSFvdkxse5rJZXpboAondOoHEc=";
+    hash = "sha256-ew2+wAM5e0bvaxK5YbfrOAdXuYHRDDwx+mRufkQhpFw=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
