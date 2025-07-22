From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.craft-cli: 3.0.0 -> 3.1.2
Date: Tue, 22 Jul 2025 09:52:53 +0000
Message-ID: <427404.patch.0ffe69f85648@nixpkgs.nixlore.dev>
In-Reply-To: <427404@nixpkgs.nixlore.dev>
References: <427404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427404/commits/0ffe69f8564863d0491469c3a334f4b7b268b8d7
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/craft-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/craft-cli/default.nix b/pkgs/development/python-modules/craft-cli/default.nix
index d7c8423d0905..3fea4555a95b 100644
--- a/pkgs/development/python-modules/craft-cli/default.nix
+++ b/pkgs/development/python-modules/craft-cli/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "craft-cli";
-  version = "3.0.0";
+  version = "3.1.2";
 
   pyproject = true;
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-cli";
     tag = version;
-    hash = "sha256-RAnvx5519iXZnJm8jtY635e0DEL7jnIgZtTCindqMTY=";
+    hash = "sha256-ryNHl/c8Pg2mGQHE9Dbd0bLU80NyCyxfhd2YQGEBN40=";
   };
 
   postPatch = ''
