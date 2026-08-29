From: "gitRaiku" <raraiku@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.apycula: 0.32 -> 0.33
Date: Sat, 29 Aug 2026 21:30:26 +0000
Message-ID: <557828.patch.43c72959a34c@nixpkgs.nixlore.dev>
In-Reply-To: <557828@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828/commits/43c72959a34c6e761af9e6657507a7cb1e4e85ce
X-GitHub-Login: gitRaiku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apycula/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apycula/default.nix b/pkgs/development/python-modules/apycula/default.nix
index f32d05c9f332..fda52ff2746b 100644
--- a/pkgs/development/python-modules/apycula/default.nix
+++ b/pkgs/development/python-modules/apycula/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apycula";
-  version = "0.32";
+  version = "0.33";
   pyproject = true;
 
   # The Pypi archive contains necessary files generated with proprietary tools.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-DWSVcIXkv6g6Zf+8SrZKQUrtOD5RKu01Xl/lo8Ov5n8=";
+    hash = "sha256-njVvWr8sH2UABEDxvTSDXBuTgaZNIHfphwiHB14IbhY=";
   };
 
   build-system = [ setuptools-scm ];
