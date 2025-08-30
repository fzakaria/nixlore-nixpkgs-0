From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbt: 1.10.9 -> 1.10.12
Date: Sat, 30 Aug 2025 12:07:03 +0000
Message-ID: <438599.patch.d7f3dbe30337@nixpkgs.nixlore.dev>
In-Reply-To: <438599@nixpkgs.nixlore.dev>
References: <438599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438599/commits/d7f3dbe3033767fdbbf65ce2bad75c403c3691b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index 61620c332ad5..7c61b804ae75 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage rec {
   pname = "dbt-core";
-  version = "1.10.9";
+  version = "1.10.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-core";
     tag = "v${version}";
-    hash = "sha256-4K00EVTOTTUHWwTpBlXKoHGof/s/H2acoWZPJ9FmBuk=";
+    hash = "sha256-SwBRLclzvSJiFb9Ys39Yp2yR8ESnHKmETFQJ4YwAAjs=";
   };
 
   sourceRoot = "${src.name}/core";
