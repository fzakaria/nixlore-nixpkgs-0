From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qdrant-client: 1.19.0 -> 1.19.1
Date: Fri, 18 Sep 2026 00:34:42 +0000
Message-ID: <564387.patch.5fdcdb17b5f0@nixpkgs.nixlore.dev>
In-Reply-To: <564387@nixpkgs.nixlore.dev>
References: <564387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564387/commits/5fdcdb17b5f00b37c9a1d0ac118eebfce96cc217
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qdrant-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qdrant-client/default.nix b/pkgs/development/python-modules/qdrant-client/default.nix
index 288bd00858fd..8253f1e4110b 100644
--- a/pkgs/development/python-modules/qdrant-client/default.nix
+++ b/pkgs/development/python-modules/qdrant-client/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "qdrant-client";
-  version = "1.19.0";
+  version = "1.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qdrant";
     repo = "qdrant-client";
     tag = "v${version}";
-    hash = "sha256-7d5FJhG5+uMBS7juolNpeYTJkPGbORXsBj7GvZSDWts=";
+    hash = "sha256-cC6VtfVlAkM619MBYSzq2RXnrVpiBcTwqoFwLW0fpCM=";
   };
 
   build-system = [ poetry-core ];
