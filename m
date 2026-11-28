From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubioath-flutter: 7.5.0 -> 7.5.1
Date: Sat, 28 Nov 2026 17:14:54 +0000
Message-ID: <594643.patch.54e3ed3f505b@nixpkgs.nixlore.dev>
In-Reply-To: <594643@nixpkgs.nixlore.dev>
References: <594643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594643/commits/54e3ed3f505b1f7dd5ead4f676cf31deaca8522f
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubioath-flutter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
index 9949d2530d9e..34ea754ef8d8 100644
--- a/pkgs/by-name/yu/yubioath-flutter/package.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/package.nix
@@ -16,13 +16,13 @@
 
 flutter347.buildFlutterApplication rec {
   pname = "yubioath-flutter";
-  version = "7.5.0";
+  version = "7.5.1";
 
   src = fetchFromGitHub {
     owner = "Yubico";
     repo = "yubioath-flutter";
     tag = version;
-    hash = "sha256-QBxb5xm2K7UaAhK7UwIlIrLQNkERc0jpBQEhv1/Z/9s=";
+    hash = "sha256-Q27+yX9OzOGJHt7CDGHjQZ8jpL2cHUdbELx1gkIJz54=";
     fetchSubmodules = true;
   };
 
