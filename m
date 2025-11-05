From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylitterbot: 2024.2.7 -> 2025.0.0
Date: Wed, 05 Nov 2025 10:30:16 +0000
Message-ID: <458782.patch.6fdd0281e0ee@nixpkgs.nixlore.dev>
In-Reply-To: <458782@nixpkgs.nixlore.dev>
References: <458782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458782/commits/6fdd0281e0eeee660b040613d3d9a2b5045a91d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylitterbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
index 918ad759c9a7..e2bb6014c31d 100644
--- a/pkgs/development/python-modules/pylitterbot/default.nix
+++ b/pkgs/development/python-modules/pylitterbot/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pylitterbot";
-  version = "2024.2.7";
+  version = "2025.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "natekspencer";
     repo = "pylitterbot";
     tag = "v${version}";
-    hash = "sha256-gBY9+cd0DKqzHKyB86NzfKkULjVXn3oBSHxyRhmMAno=";
+    hash = "sha256-Rr7QseViy6i13QbZVb8BxMWDsE9meG4NqT5B1Z+TZbc=";
   };
 
   pythonRelaxDeps = [ "deepdiff" ];
