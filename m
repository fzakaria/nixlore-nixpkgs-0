From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.std-uritemplate: 2.0.11 -> 2.0.12
Date: Fri, 17 Jul 2026 06:26:50 +0000
Message-ID: <542827.patch.5f1f3c16636d@nixpkgs.nixlore.dev>
In-Reply-To: <542827@nixpkgs.nixlore.dev>
References: <542827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542827/commits/5f1f3c16636d8cad25bcde442e797d4174efe75a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/std-uritemplate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/std-uritemplate/default.nix b/pkgs/development/python-modules/std-uritemplate/default.nix
index 0dea59c66c6b..026514d70d20 100644
--- a/pkgs/development/python-modules/std-uritemplate/default.nix
+++ b/pkgs/development/python-modules/std-uritemplate/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "std-uritemplate";
-  version = "2.0.11";
+  version = "2.0.12";
   pyproject = true;
 
   src = fetchPypi {
     pname = "std_uritemplate";
     inherit (finalAttrs) version;
-    hash = "sha256-afqeUkc41RG7S5Sz4jk8oFJKrRGOVJJZxU2zZ+BdmFI=";
+    hash = "sha256-wkXm2caATkNcRfqU7ko8ilfgiu60WvJhEByw1ROWRTQ=";
   };
 
   build-system = [ poetry-core ];
