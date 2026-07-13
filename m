From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novelwriter: 26.1 -> 26.1.2
Date: Mon, 13 Jul 2026 13:12:49 +0000
Message-ID: <541442.patch.0de5d68df10b@nixpkgs.nixlore.dev>
In-Reply-To: <541442@nixpkgs.nixlore.dev>
References: <541442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541442/commits/0de5d68df10b44f2022e84ad3af64e54f1faa23c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/novelwriter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/novelwriter/package.nix b/pkgs/by-name/no/novelwriter/package.nix
index 0a8e6a4da2a6..ca2a7f7bcd7b 100644
--- a/pkgs/by-name/no/novelwriter/package.nix
+++ b/pkgs/by-name/no/novelwriter/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 let
-  version = "26.1";
+  version = "26.1.2";
 in
 python3.pkgs.buildPythonApplication {
   pname = "novelwriter";
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication {
     owner = "vkbo";
     repo = "novelWriter";
     tag = "v${version}";
-    hash = "sha256-vvJTEfqkxnh7TWnqBtT39nVyVTVQyAKVI6fDjOiiuPk=";
+    hash = "sha256-nxItDobCQX3rnYzSkilFdW+A9P/2imJ8Pb+QZRy3Tng=";
   };
 
   nativeBuildInputs = [ qt6.wrapQtAppsHook ];
