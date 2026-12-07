From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanodbc: 3.0.8 -> 3.0.9
Date: Mon, 07 Dec 2026 23:50:30 +0000
Message-ID: <599014.patch.7e2e6eb309ed@nixpkgs.nixlore.dev>
In-Reply-To: <599014@nixpkgs.nixlore.dev>
References: <599014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599014/commits/7e2e6eb309edf585766c68080eb84a831a2fa4e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanodbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nanodbc/package.nix b/pkgs/by-name/na/nanodbc/package.nix
index 64b9ddaeffa2..aecdff7d0996 100644
--- a/pkgs/by-name/na/nanodbc/package.nix
+++ b/pkgs/by-name/na/nanodbc/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanodbc";
-  version = "3.0.8";
+  version = "3.0.9";
 
   src = fetchFromGitHub {
     owner = "nanodbc";
     repo = "nanodbc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GUC7JlI5Bp5javoTaWXsMdE3B0N9xiaHz/PlIrFkMXM=";
+    hash = "sha256-C56tR0KzXFJwA60hBC9ZpSL8dJFa1Ppkk4qDuLwPAcw=";
   };
 
   nativeBuildInputs = [ cmake ];
