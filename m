From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.rucio: 41.5.0 -> 41.5.1
Date: Fri, 23 Oct 2026 07:24:06 +0000
Message-ID: <577695.patch.bb244c671fd1@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/bb244c671fd1c218f68caac10d4ecc5c83cb7f18
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rucio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index c89aada3b8c7..daa219ffdd55 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -39,13 +39,13 @@
 }:
 
 let
-  version = "41.5.0";
+  version = "41.5.1";
 
   src = fetchFromGitHub {
     owner = "rucio";
     repo = "rucio";
     tag = version;
-    hash = "sha256-kSOKCgAf+QMUuOFsU9qrG8DhozpcUkccdKHxLhrEbe8=";
+    hash = "sha256-FR0QiUtp+YxF0S9gJYkBpUss8kISkoV9GIzNOERLQlk=";
   };
 in
 buildPythonPackage {
