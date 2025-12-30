From: "Michael Witrant" <mike+nixpkgs@lepton.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autokey: fix missing imghdr dependency
Date: Tue, 30 Dec 2025 13:08:44 +0000
Message-ID: <475309.patch.76282a59c27f@nixpkgs.nixlore.dev>
In-Reply-To: <475309@nixpkgs.nixlore.dev>
References: <475309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475309/commits/76282a59c27f1692d9426e64c29cdde730287c41
X-GitHub-Login: sigmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/456801
---
 pkgs/by-name/au/autokey/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/autokey/package.nix b/pkgs/by-name/au/autokey/package.nix
index 9e2b40106a22..15c7f51a41ef 100644
--- a/pkgs/by-name/au/autokey/package.nix
+++ b/pkgs/by-name/au/autokey/package.nix
@@ -42,6 +42,7 @@ python3Packages.buildPythonApplication rec {
     xlib
     pygobject3
     packaging
+    standard-imghdr
   ];
 
   runtimeDeps = [
