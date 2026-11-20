From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oras: 0.2.43 -> 0.2.44
Date: Fri, 20 Nov 2026 14:45:31 +0000
Message-ID: <590884.patch.f547f0c9180e@nixpkgs.nixlore.dev>
In-Reply-To: <590884@nixpkgs.nixlore.dev>
References: <590884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590884/commits/f547f0c9180ecf0c7676ba8f415337ae0de583c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oras/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oras/default.nix b/pkgs/development/python-modules/oras/default.nix
index 49c25e489b79..6cce111d2c04 100644
--- a/pkgs/development/python-modules/oras/default.nix
+++ b/pkgs/development/python-modules/oras/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oras";
-  version = "0.2.43";
+  version = "0.2.44";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oras-project";
     repo = "oras-py";
     tag = finalAttrs.version;
-    hash = "sha256-PcVRVCmAWhZ2i7kURwa83gO07chN4jVNUoR8e1vgi4s=";
+    hash = "sha256-2vEhQOk4dRQ/Da7E7vDkPOXbeK1sIXZjaEZqXKvziUo=";
   };
 
   build-system = [ setuptools ];
