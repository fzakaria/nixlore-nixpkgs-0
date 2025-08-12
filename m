From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.valkey: 6.1.0 -> 6.1.1
Date: Tue, 12 Aug 2025 22:50:46 +0000
Message-ID: <433224.patch.4e9b0c2c9adc@nixpkgs.nixlore.dev>
In-Reply-To: <433224@nixpkgs.nixlore.dev>
References: <433224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433224/commits/4e9b0c2c9adc1fc0c84f49a343a2e41474a96816
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/valkey-io/valkey-py/releases/tag/v6.1.1
---
 pkgs/development/python-modules/valkey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/valkey/default.nix b/pkgs/development/python-modules/valkey/default.nix
index 820f33f5385a..6c17fcf919a6 100644
--- a/pkgs/development/python-modules/valkey/default.nix
+++ b/pkgs/development/python-modules/valkey/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "valkey";
-  version = "6.1.0";
+  version = "6.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey-py";
     tag = "v${version}";
-    hash = "sha256-TaAkifgasirA72OSO+up0+1EUhCENKba7vPIJxhTkh8=";
+    hash = "sha256-woJYfgLNIVzTYj9q8IjXo+SXhQZkQdB/Ofv5StGy9Rc=";
   };
 
   build-system = [ setuptools ];
