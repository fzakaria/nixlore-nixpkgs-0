From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.reolink-aio: 0.21.17 -> 0.21.18
Date: Sat, 10 Oct 2026 16:53:36 +0000
Message-ID: <572549.patch.11a524c5fc52@nixpkgs.nixlore.dev>
In-Reply-To: <572549@nixpkgs.nixlore.dev>
References: <572549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572549/commits/11a524c5fc52275798f2a5284bd4d670220dd505
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/starkillerOG/reolink_aio/releases/tag/0.21.18
---
 pkgs/development/python-modules/reolink-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index 10c2909a5844..70c8a9a10d8e 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reolink-aio";
-  version = "0.21.17";
+  version = "0.21.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "reolink_aio";
     tag = finalAttrs.version;
-    hash = "sha256-BOkqsoD8o01gRRqcVL5K0iEtka3Mljy7WLGxg2KpZ8I=";
+    hash = "sha256-LjwCCOARQldmTQ6zQzb4PJkNPFu2JdSVzx+HSkYrbDA=";
   };
 
   build-system = [ setuptools ];
