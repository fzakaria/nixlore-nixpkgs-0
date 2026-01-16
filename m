From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oneanime: use flutter338
Date: Fri, 16 Jan 2026 23:40:47 +0000
Message-ID: <480852.patch.7a588efbe661@nixpkgs.nixlore.dev>
In-Reply-To: <480852@nixpkgs.nixlore.dev>
References: <480852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480852/commits/7a588efbe6611fbb131b129ef2884bcd32e58ce0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneanime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
index e037c991c751..f1d47bb9765a 100644
--- a/pkgs/by-name/on/oneanime/package.nix
+++ b/pkgs/by-name/on/oneanime/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
-  flutter335,
+  flutter338,
   fetchFromGitHub,
   autoPatchelfHook,
   desktop-file-utils,
@@ -65,7 +65,7 @@ let
     hash = "sha256-4EieR+Wys7vK+0/pWF5MkA71EeChThVGJ8J5x/8k8nA=";
   };
 in
-flutter335.buildFlutterApplication {
+flutter338.buildFlutterApplication {
   pname = "oneanime";
   inherit version src;
 
