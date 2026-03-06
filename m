From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.myst-nb: 1.3.0 -> 1.4.0
Date: Fri, 06 Mar 2026 14:27:39 +0000
Message-ID: <497239.patch.459940013830@nixpkgs.nixlore.dev>
In-Reply-To: <497239@nixpkgs.nixlore.dev>
References: <497239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497239/commits/459940013830b266975643baa410724b3d22d1a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myst-nb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/myst-nb/default.nix b/pkgs/development/python-modules/myst-nb/default.nix
index 0ee99843aaba..7d505c0fcfd7 100644
--- a/pkgs/development/python-modules/myst-nb/default.nix
+++ b/pkgs/development/python-modules/myst-nb/default.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage rec {
   pname = "myst-nb";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "myst_nb";
-    hash = "sha256-3zzUaA9Rpa9nP9RrOLVivjVZrvFHXpBu0PLmbkWHzks=";
+    hash = "sha256-wUVZjeYkRqb9AJdz3QcaQNO3YQas54DeGr38aWH2FMI=";
   };
 
   nativeBuildInputs = [ flit-core ];
