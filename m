From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioamazondevices: 6.5.6 -> 8.0.0
Date: Thu, 06 Nov 2025 15:33:27 +0000
Message-ID: <459174.patch.aa35705b586d@nixpkgs.nixlore.dev>
In-Reply-To: <459174@nixpkgs.nixlore.dev>
References: <459174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459174/commits/aa35705b586d8ca80b1fb2b099dd44f5e5d9a11d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioamazondevices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioamazondevices/default.nix b/pkgs/development/python-modules/aioamazondevices/default.nix
index c6380fc0d7fe..9581aa65045f 100644
--- a/pkgs/development/python-modules/aioamazondevices/default.nix
+++ b/pkgs/development/python-modules/aioamazondevices/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "aioamazondevices";
-  version = "6.5.6";
+  version = "8.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aioamazondevices";
     tag = "v${version}";
-    hash = "sha256-OgcOsRKqSU3k4myfHmOYaXW259LDgYWj0gXPLwabVIM=";
+    hash = "sha256-pcXCPmKaR3P93rXvCnVtoBmEAHYfZUN23wFJ3RiBA78=";
   };
 
   build-system = [ poetry-core ];
