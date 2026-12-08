From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.nexusrpc: 1.5.0 -> 1.6.0"
Date: Tue, 08 Dec 2026 04:25:19 +0000
Message-ID: <599061.patch.028c2ab52900@nixpkgs.nixlore.dev>
In-Reply-To: <599061@nixpkgs.nixlore.dev>
References: <599061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599061/commits/028c2ab52900ea0336338deed05cb98768bb65f3
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1a19f5c666d36f3b219ec0293640c866b219810f.
---
 pkgs/development/python-modules/nexusrpc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nexusrpc/default.nix b/pkgs/development/python-modules/nexusrpc/default.nix
index 2ac2e88cef7b..b1b083b68382 100644
--- a/pkgs/development/python-modules/nexusrpc/default.nix
+++ b/pkgs/development/python-modules/nexusrpc/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "nexus-rpc";
-  version = "1.6.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nexus-rpc";
     repo = "sdk-python";
     tag = version;
-    hash = "sha256-o35/KvShfpJL0ZFWVZBI3yufv1Kq00atLEg/xUZO+yA=";
+    hash = "sha256-m/aHhXqKuc7Iuhn0KPXiydnNP1fRpk9/lLBrKGIFZXE=";
     fetchSubmodules = true;
   };
 
