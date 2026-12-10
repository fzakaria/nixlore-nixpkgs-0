From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.grpcio-status: 1.85.1 -> 1.86.0
Date: Thu, 10 Dec 2026 03:54:48 +0000
Message-ID: <600140.patch.efc3b724d705@nixpkgs.nixlore.dev>
In-Reply-To: <600140@nixpkgs.nixlore.dev>
References: <600140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600140/commits/efc3b724d705d79ba5fc821585cf2f5c196c9fdb
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-status/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-status/default.nix b/pkgs/development/python-modules/grpcio-status/default.nix
index e777c14cbf9a..5c0286153c64 100644
--- a/pkgs/development/python-modules/grpcio-status/default.nix
+++ b/pkgs/development/python-modules/grpcio-status/default.nix
@@ -12,13 +12,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-status";
-  version = "1.85.1";
+  version = "1.86.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "grpcio_status";
     inherit version;
-    hash = "sha256-P2umCQ15S3FIsj8DNVrd1WvuK3gXShJ4TE2bTijIko4=";
+    hash = "sha256-p9Jhu0ksmie6a54urKreAZ50ILFsS/i/Jq0SNeeGvGA=";
   };
 
   postPatch = ''
