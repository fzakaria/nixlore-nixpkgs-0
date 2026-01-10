From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gilknocker: 0.4.2 -> 0.4.2-post3
Date: Sat, 10 Jan 2026 03:49:09 +0000
Message-ID: <478622.patch.316a482eadbd@nixpkgs.nixlore.dev>
In-Reply-To: <478622@nixpkgs.nixlore.dev>
References: <478622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478622/commits/316a482eadbddcd036452117fbd0ea52f55d36e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gilknocker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gilknocker/default.nix b/pkgs/development/python-modules/gilknocker/default.nix
index 337242804af3..29cf43a96c69 100644
--- a/pkgs/development/python-modules/gilknocker/default.nix
+++ b/pkgs/development/python-modules/gilknocker/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "gilknocker";
-  version = "0.4.2";
+  version = "0.4.2-post3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "milesgranger";
     repo = "gilknocker";
     tag = "v${version}";
-    hash = "sha256-RFLThZRxAXqF/Yzjpmafn2dVavOGJrM9U258FfLej/I=";
+    hash = "sha256-GSybOILOP0lwxUPB9a8whQvEPS7OdeHcm0pxky7gwkg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
