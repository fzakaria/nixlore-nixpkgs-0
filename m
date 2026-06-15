From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smg-grpc-proto: 0.4.8 -> 0.4.10
Date: Mon, 15 Jun 2026 23:51:00 +0000
Message-ID: <532130.patch.7179ad701dbc@nixpkgs.nixlore.dev>
In-Reply-To: <532130@nixpkgs.nixlore.dev>
References: <532130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532130/commits/7179ad701dbc7715ccf6d4af972cd9381974bcd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smg-grpc-proto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smg-grpc-proto/default.nix b/pkgs/development/python-modules/smg-grpc-proto/default.nix
index 5f25a0871d70..e4b35d5210df 100644
--- a/pkgs/development/python-modules/smg-grpc-proto/default.nix
+++ b/pkgs/development/python-modules/smg-grpc-proto/default.nix
@@ -9,7 +9,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "smg-grpc-proto";
-  version = "0.4.8";
+  version = "0.4.10";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     format = "setuptools";
     pname = "smg_grpc_proto";
     inherit (finalAttrs) version;
-    hash = "sha256-BK2sEbhHsa5/+yej9SB5A06SHB+9oCuuMmwENHJPyHY=";
+    hash = "sha256-VBVhjSUuWitD0du9LB6uMFdgBw3SRzUwgUCu0Gp0hr4=";
   };
 
   build-system = [
