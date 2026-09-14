From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.avro: 1.12.1 -> 1.12.2
Date: Mon, 14 Sep 2026 01:35:38 +0000
Message-ID: <563057.patch.e3a71eb80263@nixpkgs.nixlore.dev>
In-Reply-To: <563057@nixpkgs.nixlore.dev>
References: <563057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563057/commits/e3a71eb80263337800df8195a5ba6da42e89400c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/avro/default.nix b/pkgs/development/python-modules/avro/default.nix
index 30b7c1ed7694..882c6fc3a818 100644
--- a/pkgs/development/python-modules/avro/default.nix
+++ b/pkgs/development/python-modules/avro/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "avro";
-  version = "1.12.1";
+  version = "1.12.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-xbjdLdTBCBbw3BJ8wpz9Q7XkBc9+aEDolGCgJL89CY0=";
+    hash = "sha256-6QDntZpHgfY9npNeiPbsUMTWC+P0rfnGO1HtOdV4/gg=";
   };
 
   build-system = [ setuptools ];
