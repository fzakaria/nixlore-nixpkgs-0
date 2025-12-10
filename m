From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wyoming: add missing flask[async] optional
Date: Wed, 10 Dec 2025 21:41:37 +0000
Message-ID: <469723.patch.1d5769599719@nixpkgs.nixlore.dev>
In-Reply-To: <469723@nixpkgs.nixlore.dev>
References: <469723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469723/commits/1d5769599719893cc55743299a2490f88fd4d30a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wyoming/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wyoming/default.nix b/pkgs/development/python-modules/wyoming/default.nix
index f85c29309ea7..7754278e1a71 100644
--- a/pkgs/development/python-modules/wyoming/default.nix
+++ b/pkgs/development/python-modules/wyoming/default.nix
@@ -37,7 +37,8 @@ buildPythonPackage rec {
     http = [
       flask
       swagger-ui-py
-    ];
+    ]
+    ++ flask.optional-dependencies.async;
     zeroconf = [ zeroconf ];
   };
 
