From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite-web: 0.6.4 -> 0.6.5
Date: Sun, 19 Oct 2025 20:57:38 +0000
Message-ID: <453608.patch.5e7f0e52a367@nixpkgs.nixlore.dev>
In-Reply-To: <453608@nixpkgs.nixlore.dev>
References: <453608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453608/commits/5e7f0e52a36762fedcf1a2900e06d3aa1e693569
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlite-web/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlite-web/package.nix b/pkgs/by-name/sq/sqlite-web/package.nix
index b1128260999b..eaf4e3a0ea4d 100644
--- a/pkgs/by-name/sq/sqlite-web/package.nix
+++ b/pkgs/by-name/sq/sqlite-web/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sqlite-web";
-  version = "0.6.4";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5Bdd1C9M3HjvfDKdVvGSQ+/I0Iimvf1MZwPonRiqwqU=";
+    hash = "sha256-/Asqu2XEVCS5sFW2GB/W/int1gCZIIgZq8yrevoQ7Yo=";
   };
 
   build-system = with python3Packages; [ setuptools ];
