From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gtg: depend on vobject
Date: Sun, 09 Nov 2025 00:34:42 +0000
Message-ID: <459917.patch.1df8f986590c@nixpkgs.nixlore.dev>
In-Reply-To: <459917@nixpkgs.nixlore.dev>
References: <459917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459917/commits/1df8f986590c21d0602a6dd61f3163846c19af53
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is no longer a dependency of python3Packages.caldav.
---
 pkgs/by-name/gt/gtg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gt/gtg/package.nix b/pkgs/by-name/gt/gtg/package.nix
index 4bcbe2a441e0..8abd74e7e25f 100644
--- a/pkgs/by-name/gt/gtg/package.nix
+++ b/pkgs/by-name/gt/gtg/package.nix
@@ -62,6 +62,7 @@ python3Packages.buildPythonApplication rec {
     gst-python
     liblarch
     caldav
+    vobject
   ];
 
   nativeCheckInputs = with python3Packages; [
