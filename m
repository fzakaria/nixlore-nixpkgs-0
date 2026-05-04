From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.contexter: set license
Date: Mon, 04 May 2026 10:21:03 +0000
Message-ID: <516435.patch.cfe5ce658a97@nixpkgs.nixlore.dev>
In-Reply-To: <516435@nixpkgs.nixlore.dev>
References: <516435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516435/commits/cfe5ce658a97daaf81a9f51097ae5f5181b83171
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://bitbucket.org/defnull/contexter/src/master/LICENSE.txt
---
 pkgs/development/python-modules/contexter/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/contexter/default.nix b/pkgs/development/python-modules/contexter/default.nix
index 3690d8fff16c..9c359cab7b7b 100644
--- a/pkgs/development/python-modules/contexter/default.nix
+++ b/pkgs/development/python-modules/contexter/default.nix
@@ -14,5 +14,7 @@ buildPythonPackage rec {
     sha256 = "c730890b1a915051414a6350d8ea1cddca7d01d8f756badedb30b9bf305ea0a8";
   };
 
-  meta = { };
+  meta = {
+    license = lib.licenses.mit;
+  };
 }
