From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pika: 1.3.2 -> 1.4.0b0
Date: Sun, 31 Aug 2025 14:45:17 +0000
Message-ID: <438934.patch.7e2d908eec05@nixpkgs.nixlore.dev>
In-Reply-To: <438934@nixpkgs.nixlore.dev>
References: <438934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438934/commits/7e2d908eec0547c954cdfc316006da6edd425f41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pika/default.nix b/pkgs/development/python-modules/pika/default.nix
index 57800a6a7b75..666384a8f431 100644
--- a/pkgs/development/python-modules/pika/default.nix
+++ b/pkgs/development/python-modules/pika/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "pika";
-  version = "1.3.2";
+  version = "1.4.0b0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "pika";
     repo = "pika";
     tag = version;
-    hash = "sha256-60Z+y3YXazUghfnOy4e7HzM18iju5m5OEt4I3Wg6ty4=";
+    hash = "sha256-c9pnVrrxH/kwTuOHjWFZrvg3KeHkJtOUyNltQ1vOMVg=";
   };
 
   nativeBuildInputs = [ setuptools ];
