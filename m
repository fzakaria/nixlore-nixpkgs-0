From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.apache-beam: relax protobuf
Date: Fri, 20 Mar 2026 16:33:44 +0000
Message-ID: <501672.patch.1b21b7cbe5e8@nixpkgs.nixlore.dev>
In-Reply-To: <501672@nixpkgs.nixlore.dev>
References: <501672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501672/commits/1b21b7cbe5e822c293e21a559caa8c3d06fa343b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-beam/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 0185e06c1973..2baa9c9e8486 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -90,6 +90,7 @@ buildPythonPackage (finalAttrs: {
     "httplib2"
     "jsonpickle"
     "objsize"
+    "protobuf"
     "pyarrow"
   ];
 
