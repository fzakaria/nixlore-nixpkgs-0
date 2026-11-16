From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nominal: 1.104.3 -> 1.181.0
Date: Mon, 16 Nov 2026 05:11:03 +0000
Message-ID: <588897.patch.21f0dcf2acbb@nixpkgs.nixlore.dev>
In-Reply-To: <588897@nixpkgs.nixlore.dev>
References: <588897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588897/commits/21f0dcf2acbb3e2cf57684f6db6f3aadacc138fb
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nominal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
index fc25025b6311..80d6abe755f4 100644
--- a/pkgs/development/python-modules/nominal/default.nix
+++ b/pkgs/development/python-modules/nominal/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "nominal";
-  version = "1.104.3";
+  version = "1.181.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nominal-io";
     repo = "nominal-client";
     tag = "v${version}";
-    hash = "sha256-+hJzDQND+eQ/za+V7HXHhwoGfIusXBUUWWSYwWu39ew=";
+    hash = "sha256-UEK3eGsFcA8m+rRoHYkUGUuduSVKyx2Vz0nRPaHCzIA=";
   };
 
   build-system = [ hatchling ];
