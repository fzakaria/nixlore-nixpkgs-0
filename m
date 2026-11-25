From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.json-stream: 2.5.2 -> 2.5.5
Date: Wed, 25 Nov 2026 07:57:46 +0000
Message-ID: <592913.patch.db65040863f0@nixpkgs.nixlore.dev>
In-Reply-To: <592913@nixpkgs.nixlore.dev>
References: <592913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592913/commits/db65040863f0c0efdfe51d4193ae1c2e11035961
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/json-stream/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/json-stream/default.nix b/pkgs/development/python-modules/json-stream/default.nix
index e8f106b32a38..ef045589ea20 100644
--- a/pkgs/development/python-modules/json-stream/default.nix
+++ b/pkgs/development/python-modules/json-stream/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "json-stream";
-  version = "2.5.2";
+  version = "2.5.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "daggaz";
     repo = "json-stream";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u3QZmLIZAYzO1NYQnZHxyqnslMayfK6xzT4vXQCymag=";
+    hash = "sha256-UC9+F+AeAKxY8hN+b0LvXETy9uNjBs+4GA7xGXeD+wU=";
   };
 
   build-system = [ setuptools ];
