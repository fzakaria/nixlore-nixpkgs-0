From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sysv-ipc: 1.1.0 -> 1.2.0
Date: Sun, 11 Jan 2026 06:45:51 +0000
Message-ID: <478941.patch.33a4b7727885@nixpkgs.nixlore.dev>
In-Reply-To: <478941@nixpkgs.nixlore.dev>
References: <478941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478941/commits/33a4b7727885e2bb71b377c831b072deae25593f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sysv-ipc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sysv-ipc/default.nix b/pkgs/development/python-modules/sysv-ipc/default.nix
index d3eefd6d81c2..57f398069471 100644
--- a/pkgs/development/python-modules/sysv-ipc/default.nix
+++ b/pkgs/development/python-modules/sysv-ipc/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "sysv-ipc";
-  version = "1.1.0";
+  version = "1.2.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "sysv_ipc";
     inherit version;
-    sha256 = "0f063cbd36ec232032e425769ebc871f195a7d183b9af32f9901589ea7129ac3";
+    sha256 = "sha256-75arM7ti5NFBQvC+BSTcwMPHDJZELfL8dzxnt8dRQZk=";
   };
 
   meta = {
