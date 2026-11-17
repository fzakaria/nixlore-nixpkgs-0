From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odsgenerator: 1.17.0 -> 1.18.0
Date: Tue, 17 Nov 2026 04:19:55 +0000
Message-ID: <589312.patch.275c168bd337@nixpkgs.nixlore.dev>
In-Reply-To: <589312@nixpkgs.nixlore.dev>
References: <589312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589312/commits/275c168bd3379af5d9f1898889d1a00f4455be8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odsgenerator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odsgenerator/default.nix b/pkgs/development/python-modules/odsgenerator/default.nix
index 402b7bae81f1..9febe7edfaa5 100644
--- a/pkgs/development/python-modules/odsgenerator/default.nix
+++ b/pkgs/development/python-modules/odsgenerator/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "odsgenerator";
-  version = "1.17.0";
+  version = "1.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdum";
     repo = "odsgenerator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+EwjZG2hSXBVApjrGdd1Pja/w6ny15Vqud2nya+ei5g=";
+    hash = "sha256-Khq4TDbTMTD/vuZ6Gicrt9cDuGo9PmiT8aKvePyKPtg=";
   };
 
   build-system = [ uv-build ];
