From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pystemd: 0.15.3 -> 0.16.0
Date: Tue, 08 Dec 2026 22:16:49 +0000
Message-ID: <599598.patch.c236c9d1190e@nixpkgs.nixlore.dev>
In-Reply-To: <599598@nixpkgs.nixlore.dev>
References: <599598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599598/commits/c236c9d1190ee5745b48f46e259d11aa4bbee31f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystemd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pystemd/default.nix b/pkgs/development/python-modules/pystemd/default.nix
index 210132ca92ca..da9b0b24889a 100644
--- a/pkgs/development/python-modules/pystemd/default.nix
+++ b/pkgs/development/python-modules/pystemd/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pystemd";
-  version = "0.15.3";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "systemd";
     repo = "pystemd";
     tag = "v${version}";
-    hash = "sha256-qFBa2hIcF0hyb+QyVpFG0qOpWsVVVTGCqgfChic6JCI=";
+    hash = "sha256-34/IwWd2mygbONNP74U0lpyfsqV0RILkIcD+DfYkfyc=";
   };
 
   buildInputs = [ systemd ];
