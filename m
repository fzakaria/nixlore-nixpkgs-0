From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.litestar: libvalkey is not available yet
Date: Thu, 11 Sep 2025 21:26:34 +0000
Message-ID: <442198.patch.16a1adab38ec@nixpkgs.nixlore.dev>
In-Reply-To: <442198@nixpkgs.nixlore.dev>
References: <442198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442198/commits/16a1adab38ec532d3f3b0a3eaa10e2abcb2171c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litestar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/litestar/default.nix b/pkgs/development/python-modules/litestar/default.nix
index 7115f038800c..e9e837b682d7 100644
--- a/pkgs/development/python-modules/litestar/default.nix
+++ b/pkgs/development/python-modules/litestar/default.nix
@@ -44,7 +44,7 @@
   time-machine,
   typing-extensions,
   uvicorn,
-  valkey,
+  # valkey,
 
   # tests
   httpx-sse,
@@ -122,7 +122,7 @@ buildPythonPackage rec {
     redis = [ redis ] ++ redis.optional-dependencies.hiredis;
     # sqlalchemy = [ advanced-alchemy ];
     structlog = [ structlog ];
-    valkey = [ valkey ] ++ valkey.optional-dependencies.libvalkey;
+    # valkey = [ valkey ] ++ valkey.optional-dependencies.libvalkey;
     yaml = [ pyyaml ];
   };
 
