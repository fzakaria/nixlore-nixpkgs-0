From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binary: 5.3 -> 5.4
Date: Mon, 23 Mar 2026 17:35:02 +0000
Message-ID: <502737.patch.e92e760cea74@nixpkgs.nixlore.dev>
In-Reply-To: <502737@nixpkgs.nixlore.dev>
References: <502737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502737/commits/e92e760cea742d39a486cee84546fac5fea6d722
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binary/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
index ebc211442d8c..10f9ceddd063 100644
--- a/pkgs/by-name/bi/binary/package.nix
+++ b/pkgs/by-name/bi/binary/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "binary";
-  version = "5.3";
+  version = "5.4";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "fizzyizzy05";
     repo = "binary";
     tag = finalAttrs.version;
-    hash = "sha256-kJLEDE/jHKc/VDGa0lcm4eM7nEMam0fbEW8YJVfc7OY=";
+    hash = "sha256-Yz+DMTf89QY7W6WrInNvHz8sx3uCOch/zU/FssY90eA=";
   };
 
   strictDeps = true;
