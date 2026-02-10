From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snakefmt: 0.11.3 -> 0.11.4
Date: Tue, 10 Feb 2026 18:03:41 +0000
Message-ID: <489158.patch.48d37d549828@nixpkgs.nixlore.dev>
In-Reply-To: <489158@nixpkgs.nixlore.dev>
References: <489158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489158/commits/48d37d549828ed6d0f101c3ffcb4472a5fda776a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snakefmt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snakefmt/package.nix b/pkgs/by-name/sn/snakefmt/package.nix
index fd9ff177ec02..5bc3805f96fc 100644
--- a/pkgs/by-name/sn/snakefmt/package.nix
+++ b/pkgs/by-name/sn/snakefmt/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "snakefmt";
-  version = "0.11.3";
+  version = "0.11.4";
   pyproject = true;
 
   disabled = python3.pythonOlder "3.11";
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-PvuC9mwFl3EhJq1UDsFc7iTXl+RDiU/YbM9qqQdQbsA=";
+    hash = "sha256-LfJVYdViI88L/DtfUD1znBHUiLQb7MKhyJ2jhFCW4+Y=";
   };
 
   build-system = with python3.pkgs; [ hatchling ];
