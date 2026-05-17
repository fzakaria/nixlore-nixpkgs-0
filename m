From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.life360: 7.0.1 -> 7.1.0
Date: Sun, 17 May 2026 07:08:57 +0000
Message-ID: <521175.patch.726a0d3af341@nixpkgs.nixlore.dev>
In-Reply-To: <521175@nixpkgs.nixlore.dev>
References: <521175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521175/commits/726a0d3af341e759b37a35d1ddd2c4b37826e262
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/life360/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/life360/default.nix b/pkgs/development/python-modules/life360/default.nix
index a0dc30d33258..5892c19f5cf8 100644
--- a/pkgs/development/python-modules/life360/default.nix
+++ b/pkgs/development/python-modules/life360/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "life360";
-  version = "7.0.1";
+  version = "7.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pnbruckner";
     repo = "life360";
     tag = "v${version}";
-    hash = "sha256-GkCs479lXcnCvb5guxyc+ZuZdiH4n8uD2VbkC+yijgg=";
+    hash = "sha256-D7ZtC9WrGTuU7cOs37P+y9zqOrOlfa919FVicejy6n4=";
   };
 
   build-system = [ setuptools ];
