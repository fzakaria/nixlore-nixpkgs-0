From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucio: 41.5.1 -> 41.5.2
Date: Mon, 23 Nov 2026 20:49:29 +0000
Message-ID: <592254.patch.16f2289b0a6c@nixpkgs.nixlore.dev>
In-Reply-To: <592254@nixpkgs.nixlore.dev>
References: <592254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592254/commits/16f2289b0a6cd71526fa1e84ab5b4eae8bc97039
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rucio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index daa219ffdd55..e8c2634b4d67 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -39,13 +39,13 @@
 }:
 
 let
-  version = "41.5.1";
+  version = "41.5.2";
 
   src = fetchFromGitHub {
     owner = "rucio";
     repo = "rucio";
     tag = version;
-    hash = "sha256-FR0QiUtp+YxF0S9gJYkBpUss8kISkoV9GIzNOERLQlk=";
+    hash = "sha256-d532/+JtW0mldo2gLi/ecSvdCsbWDaMGkKrOjLglSPY=";
   };
 in
 buildPythonPackage {
