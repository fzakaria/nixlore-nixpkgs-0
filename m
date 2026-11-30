From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nexusrpc: 1.5.0 -> 1.6.0
Date: Mon, 30 Nov 2026 03:01:13 +0000
Message-ID: <595337.patch.1a19f5c666d3@nixpkgs.nixlore.dev>
In-Reply-To: <595337@nixpkgs.nixlore.dev>
References: <595337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595337/commits/1a19f5c666d36f3b219ec0293640c866b219810f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nexusrpc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nexusrpc/default.nix b/pkgs/development/python-modules/nexusrpc/default.nix
index b1b083b68382..2ac2e88cef7b 100644
--- a/pkgs/development/python-modules/nexusrpc/default.nix
+++ b/pkgs/development/python-modules/nexusrpc/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "nexus-rpc";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nexus-rpc";
     repo = "sdk-python";
     tag = version;
-    hash = "sha256-m/aHhXqKuc7Iuhn0KPXiydnNP1fRpk9/lLBrKGIFZXE=";
+    hash = "sha256-o35/KvShfpJL0ZFWVZBI3yufv1Kq00atLEg/xUZO+yA=";
     fetchSubmodules = true;
   };
 
