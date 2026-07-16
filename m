From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypresence: 4.6.1 -> 4.6.2
Date: Thu, 16 Jul 2026 13:24:39 +0000
Message-ID: <542575.patch.99ca487ba836@nixpkgs.nixlore.dev>
In-Reply-To: <542575@nixpkgs.nixlore.dev>
References: <542575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542575/commits/99ca487ba836de5d6bdfc2c4da9c3dd684c5e77e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypresence/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypresence/default.nix b/pkgs/development/python-modules/pypresence/default.nix
index dfc2e9cc2fb2..288136f35569 100644
--- a/pkgs/development/python-modules/pypresence/default.nix
+++ b/pkgs/development/python-modules/pypresence/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 let
-  version = "4.6.1";
+  version = "4.6.2";
 in
 buildPythonPackage {
   pname = "pypresence";
@@ -16,7 +16,7 @@ buildPythonPackage {
     owner = "qwertyquerty";
     repo = "pypresence";
     tag = "v${version}";
-    hash = "sha256-VvVHJ3S+Yusq4cK4KyDQlnL3VwAyrZqNKYzEgJPU8Vk=";
+    hash = "sha256-dYV9AoTAJ3h141PtQB258N2xDzydKdMrLFvNZRbv36E=";
   };
 
   build-system = [ setuptools ];
