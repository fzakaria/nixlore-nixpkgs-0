From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.marshmallow: 3.26.1 -> 3.26.2
Date: Mon, 05 Jan 2026 20:59:45 +0000
Message-ID: <477278.patch.20e28a3dcf29@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/20e28a3dcf29772e719b7f0a0c5c0b9770083bb8
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/marshmallow-code/marshmallow/blob/3.26.2/CHANGELOG.rst

(cherry picked from commit 851e2016fb4e01ed25055143a6e5ef0a2896f404)
---
 pkgs/development/python-modules/marshmallow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
index 4c065eb081de..89546af2159c 100644
--- a/pkgs/development/python-modules/marshmallow/default.nix
+++ b/pkgs/development/python-modules/marshmallow/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "marshmallow";
-  version = "3.26.1";
+  version = "3.26.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marshmallow-code";
     repo = "marshmallow";
     tag = version;
-    hash = "sha256-l5pEhv8D6jRlU24SlsGQEkXda/b7KUdP9mAqrZCbl38=";
+    hash = "sha256-ioe+aZHOW8r3wF3UknbTjAP0dEggd/NL9PTkPVQ46zM=";
   };
 
   nativeBuildInputs = [ flit-core ];
