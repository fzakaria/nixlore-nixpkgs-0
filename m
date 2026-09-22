From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arouteserver: 1.23.2 -> 1.24.0
Date: Tue, 22 Sep 2026 21:55:55 +0000
Message-ID: <566018.patch.6e24519b7746@nixpkgs.nixlore.dev>
In-Reply-To: <566018@nixpkgs.nixlore.dev>
References: <566018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566018/commits/6e24519b7746d64b6af534eb0a9b55227db8823b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arouteserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arouteserver/package.nix b/pkgs/by-name/ar/arouteserver/package.nix
index 3a5999b6ead6..ffdb60a54545 100644
--- a/pkgs/by-name/ar/arouteserver/package.nix
+++ b/pkgs/by-name/ar/arouteserver/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "arouteserver";
-  version = "1.23.2";
+  version = "1.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pierky";
     repo = "arouteserver";
     tag = "v${version}";
-    hash = "sha256-qPU1eBEAlF6wcI1KEBtSuf0a+pKsqoCN0mtAPjIr+0c=";
+    hash = "sha256-zZYRs06PogyXKM0mwWIpvQLty4UPKbPeaMQE4sYBb1s=";
   };
 
   postPatch = ''
