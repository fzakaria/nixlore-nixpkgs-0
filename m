From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.petl: 1.8.0 -> 1.8.1
Date: Wed, 09 Dec 2026 10:28:28 +0000
Message-ID: <599776.patch.aa22bf3ba128@nixpkgs.nixlore.dev>
In-Reply-To: <599776@nixpkgs.nixlore.dev>
References: <599776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599776/commits/aa22bf3ba1282cb273e0076d4fd24cb1201311a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/petl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
index 7edcc0d6aa25..d3623df452bd 100644
--- a/pkgs/development/python-modules/petl/default.nix
+++ b/pkgs/development/python-modules/petl/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "petl";
-  version = "1.8.0";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "petl-developers";
     repo = "petl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eyTKPuarkuZZ7HOzxEgQFv4zt8vRan06MM8rqU22Mq4=";
+    hash = "sha256-6FAK58HD727hBmxZ3B8H/KqZwLYrw8O5UEkW/oNfo2g=";
   };
 
   build-system = [
