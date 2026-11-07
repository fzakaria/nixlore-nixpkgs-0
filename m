From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.h5io: 0.2.5 -> 0.2.6
Date: Sat, 07 Nov 2026 08:51:45 +0000
Message-ID: <584336.patch.7037e3f2c961@nixpkgs.nixlore.dev>
In-Reply-To: <584336@nixpkgs.nixlore.dev>
References: <584336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584336/commits/7037e3f2c961df52e949a60d3f9ef6329ed71184
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5io/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/h5io/default.nix b/pkgs/development/python-modules/h5io/default.nix
index 39f6c827158c..e0c7ab46b746 100644
--- a/pkgs/development/python-modules/h5io/default.nix
+++ b/pkgs/development/python-modules/h5io/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "h5io";
-  version = "0.2.5";
+  version = "0.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "h5io";
     repo = "h5io";
     tag = "h5io-${version}";
-    hash = "sha256-ZkG9e7KtDvoRq9XCExYseE+Z7tMQTWcSiwsSrN5prdI=";
+    hash = "sha256-y3QLTsC9Vv+lttgp8gSsGPPG4iPywsMRnyc8hMLUN38=";
   };
 
   build-system = [ setuptools-scm ];
