From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autoflake: 2.3.1 -> 2.3.2
Date: Thu, 19 Feb 2026 01:22:58 +0000
Message-ID: <491941.patch.0d42c10484a5@nixpkgs.nixlore.dev>
In-Reply-To: <491941@nixpkgs.nixlore.dev>
References: <491941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491941/commits/0d42c10484a5114db5608ae6f55cc5fba371d66e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autoflake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
index 88f59f4436cd..5b7a6475eeeb 100644
--- a/pkgs/development/python-modules/autoflake/default.nix
+++ b/pkgs/development/python-modules/autoflake/default.nix
@@ -8,12 +8,12 @@
 }:
 buildPythonPackage rec {
   pname = "autoflake";
-  version = "2.3.1";
+  version = "2.3.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-yYt13FsKhkWcTwGh0yrH60M47EMXpEaVFf8eaH7NkJ4=";
+    hash = "sha256-c9OyK62JA0h596SHHCecjRibPywLnZ4nS45bRowX+aA=";
   };
 
   nativeBuildInputs = [ hatchling ];
