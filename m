From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.onecache: 0.7.1 -> 0.8.0
Date: Sat, 15 Nov 2025 05:11:55 +0000
Message-ID: <461822.patch.18bb533e337d@nixpkgs.nixlore.dev>
In-Reply-To: <461822@nixpkgs.nixlore.dev>
References: <461822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461822/commits/18bb533e337d74f2b29167fd5fa949c836b2701a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onecache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onecache/default.nix b/pkgs/development/python-modules/onecache/default.nix
index d5baed55f2b3..d3398a7266b7 100644
--- a/pkgs/development/python-modules/onecache/default.nix
+++ b/pkgs/development/python-modules/onecache/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "onecache";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "sonic182";
     repo = "onecache";
     tag = version;
-    hash = "sha256-uUtH2MIsnAa3cC5W1NEecrSScpKsKLFrqz7f3WdAO70=";
+    hash = "sha256-W+5AF5W7Unz5EnAum4WOrKRKet1efzwmEryB2WWlRKY=";
   };
 
   build-system = [ poetry-core ];
