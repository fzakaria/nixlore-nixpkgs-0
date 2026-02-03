From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: set pname
Date: Tue, 03 Feb 2026 21:00:09 +0000
Message-ID: <486680.patch.a8acebcc2602@nixpkgs.nixlore.dev>
In-Reply-To: <486680@nixpkgs.nixlore.dev>
References: <486680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486680/commits/a8acebcc2602b53a4b7206ff4e547a3f73da462d
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/sdk-symlink.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/flutter/sdk-symlink.nix b/pkgs/development/compilers/flutter/sdk-symlink.nix
index d71bd5d09428..d8ddd9bd0c2e 100644
--- a/pkgs/development/compilers/flutter/sdk-symlink.nix
+++ b/pkgs/development/compilers/flutter/sdk-symlink.nix
@@ -6,6 +6,7 @@ flutter:
 
 let
   self = symlinkJoin {
+    inherit (flutter) pname;
     name = "${flutter.name}-sdk-links";
     paths = [
       flutter
