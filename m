From: "Joaqim Planstedt" <mail@joaqim.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ntfyr: add nativeBuildInput: appstream-glib
Date: Sat, 25 Apr 2026 17:44:14 +0000
Message-ID: <513415.patch.b466cf2de7ff@nixpkgs.nixlore.dev>
In-Reply-To: <513415@nixpkgs.nixlore.dev>
References: <513415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513415/commits/b466cf2de7ff639408ccbcda50a5c2ea29254225
X-GitHub-Login: Joaqim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model claude-opus-4-7)
---
 pkgs/by-name/nt/ntfyr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nt/ntfyr/package.nix b/pkgs/by-name/nt/ntfyr/package.nix
index dc3972c654a7..af54218a1a82 100644
--- a/pkgs/by-name/nt/ntfyr/package.nix
+++ b/pkgs/by-name/nt/ntfyr/package.nix
@@ -18,6 +18,7 @@
   blueprint-compiler,
   libadwaita,
   sqlite,
+  appstream-glib,
 }:
 let
   pname = "ntfyr";
@@ -41,6 +42,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     appstream
+    appstream-glib
     blueprint-compiler
     cargo
     desktop-file-utils
