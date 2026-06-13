From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asana: 5.2.4 -> 5.5.1
Date: Sat, 13 Jun 2026 12:11:25 +0000
Message-ID: <531344.patch.33920af24dfe@nixpkgs.nixlore.dev>
In-Reply-To: <531344@nixpkgs.nixlore.dev>
References: <531344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531344/commits/33920af24dfeed5706831b64ca509dac92874f78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asana/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asana/default.nix b/pkgs/development/python-modules/asana/default.nix
index 65c1153aa194..b44594b65832 100644
--- a/pkgs/development/python-modules/asana/default.nix
+++ b/pkgs/development/python-modules/asana/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asana";
-  version = "5.2.4";
+  version = "5.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "asana";
     repo = "python-asana";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bfq3FKJoZE8edAAFVNYYrLJ8vp44QYboEVsCGsI5WMY=";
+    hash = "sha256-KHuuI02Bql41EX/kvYT0mBEu6sNSNbkWqSe7e7yTfZY=";
   };
 
   build-system = [ setuptools ];
