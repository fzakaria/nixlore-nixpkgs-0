From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.labelbox: 7.12.0 -> 7.17.0
Date: Fri, 23 Oct 2026 00:01:02 +0000
Message-ID: <577575.patch.29930bdc8035@nixpkgs.nixlore.dev>
In-Reply-To: <577575@nixpkgs.nixlore.dev>
References: <577575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577575/commits/29930bdc80355ed2bd2050b8f7c7a508ec2d5b72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/labelbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index 1eea40eb1e0e..2e1da1f5ef85 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "labelbox";
-  version = "7.12.0";
+  version = "7.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Labelbox";
     repo = "labelbox-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a3G9Jl1IfbLyI7RZY32zZTbPg8EpSZUrNy12A01Y+Qc=";
+    hash = "sha256-GGzB/Ik9jS1JjRXCvc3sURKnMKqwb6aqhGR6yHxnegE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/labelbox";
