From: "Michael Witrant" <mike+nixpkgs@lepton.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] autokey: fix missing imghdr dependency
Date: Mon, 05 Jan 2026 20:59:31 +0000
Message-ID: <477278.patch.c760fcb69c99@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/c760fcb69c9957afd038c2b6535f066d3558bb2e
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/456801

(cherry picked from commit 76282a59c27f1692d9426e64c29cdde730287c41)
---
 pkgs/by-name/au/autokey/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/autokey/package.nix b/pkgs/by-name/au/autokey/package.nix
index 43779249f897..6856747f2aca 100644
--- a/pkgs/by-name/au/autokey/package.nix
+++ b/pkgs/by-name/au/autokey/package.nix
@@ -47,6 +47,7 @@ python3Packages.buildPythonApplication rec {
     xlib
     pygobject3
     packaging
+    standard-imghdr
   ];
 
   runtimeDeps = [
