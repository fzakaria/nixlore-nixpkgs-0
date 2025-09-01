From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monophony: unpin ytmusicapi
Date: Mon, 01 Sep 2025 18:31:16 +0000
Message-ID: <439282.patch.576cd99d067e@nixpkgs.nixlore.dev>
In-Reply-To: <439282@nixpkgs.nixlore.dev>
References: <439282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439282/commits/576cd99d067e18f7d5d64142783440761f34e310
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monophony/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
index 5fc758e6da3a..9b63ad9e6900 100644
--- a/pkgs/by-name/mo/monophony/package.nix
+++ b/pkgs/by-name/mo/monophony/package.nix
@@ -52,7 +52,10 @@ python3Packages.buildPythonApplication rec {
     gstreamer
   ]);
 
-  pythonRelaxDeps = [ "mpris_server" ];
+  pythonRelaxDeps = [
+    "mpris_server"
+    "ytmusicapi"
+  ];
 
   postInstall = ''
     make install prefix=$out
