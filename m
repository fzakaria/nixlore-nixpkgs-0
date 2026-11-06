From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tika-client: 1.0.0 -> 2.0.0
Date: Fri, 06 Nov 2026 03:24:08 +0000
Message-ID: <583852.patch.885bd785a0fc@nixpkgs.nixlore.dev>
In-Reply-To: <583852@nixpkgs.nixlore.dev>
References: <583852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583852/commits/885bd785a0fcd1ee4b9f7e70511182132080afa3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tika-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tika-client/default.nix b/pkgs/development/python-modules/tika-client/default.nix
index 8734b178f890..715951524e5e 100644
--- a/pkgs/development/python-modules/tika-client/default.nix
+++ b/pkgs/development/python-modules/tika-client/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "tika-client";
-  version = "1.0.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stumpylog";
     repo = "tika-client";
     tag = version;
-    hash = "sha256-ZXtNHjdbAzur6lRZIom+wDMhXgpqQxvHPQMxjXJDwlw=";
+    hash = "sha256-yJvjT2VFxGEmszNxtNuiUNMP9gtlvM7WoULW9cSL5Lg=";
   };
 
   build-system = [ hatchling ];
