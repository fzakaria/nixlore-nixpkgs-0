From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nomadnet: 1.4.4 -> 1.5.0
Date: Sat, 07 Nov 2026 17:49:52 +0000
Message-ID: <584607.patch.9c25b3901d27@nixpkgs.nixlore.dev>
In-Reply-To: <584607@nixpkgs.nixlore.dev>
References: <584607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584607/commits/9c25b3901d27d845e168e0060f1d0e3ef8519870
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nomadnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nomadnet/default.nix b/pkgs/development/python-modules/nomadnet/default.nix
index 77fd6b25b168..863996f8c233 100644
--- a/pkgs/development/python-modules/nomadnet/default.nix
+++ b/pkgs/development/python-modules/nomadnet/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nomadnet";
-  version = "1.4.4";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version pname;
-    hash = "sha256-f9QzuJB1WzGHvEQNUC9v1Q7JtZu/ZVKD3/RNQnTPGzU=";
+    hash = "sha256-TAZDhxmdnNMrYsfYPOdw37b+JNQJLtZXWND2s+9Yub8=";
   };
 
   build-system = [ setuptools ];
