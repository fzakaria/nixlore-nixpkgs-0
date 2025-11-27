From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/43] gtg: depend on vobject
Date: Thu, 27 Nov 2025 00:21:52 +0000
Message-ID: <465435.patch.7782f8639ecb@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/7782f8639ecbd7f3a489e02ec0ab3538f5ab6951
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
