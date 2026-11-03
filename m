From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-beam: relax pillow
Date: Tue, 03 Nov 2026 14:04:36 +0000
Message-ID: <582696.patch.657c9e17f309@nixpkgs.nixlore.dev>
In-Reply-To: <582696@nixpkgs.nixlore.dev>
References: <582696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582696/commits/657c9e17f3090ab92ba10fc0fc9d18e8646dc2ea
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-beam/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 6ad5f4f07e41..ed1222522193 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -103,6 +103,7 @@ buildPythonPackage (finalAttrs: {
     "numpy"
     "objsize"
     "protobuf"
+    "pillow" # remove after 2.78.0 update
   ];
 
   build-system = [
