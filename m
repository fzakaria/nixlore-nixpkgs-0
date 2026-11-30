From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safety-schemas: 0.0.21 -> 0.0.22
Date: Mon, 30 Nov 2026 15:48:58 +0000
Message-ID: <595627.patch.e135d4796364@nixpkgs.nixlore.dev>
In-Reply-To: <595627@nixpkgs.nixlore.dev>
References: <595627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595627/commits/e135d47963642d102ad4945c9d403f98ab152a8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safety-schemas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/safety-schemas/default.nix b/pkgs/development/python-modules/safety-schemas/default.nix
index 2643574b565a..2583a4c02b8e 100644
--- a/pkgs/development/python-modules/safety-schemas/default.nix
+++ b/pkgs/development/python-modules/safety-schemas/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "safety-schemas";
-  version = "0.0.21";
+  version = "0.0.22";
   pyproject = true;
 
   src = fetchPypi {
     pname = "safety_schemas";
     inherit (finalAttrs) version;
-    hash = "sha256-BrbSiUZK0VHDrbnoMe6jH5oigNC5vNN1A9uw0D00JfI=";
+    hash = "sha256-TdTAFrwOTG6z6R4LuHkEy6wC+KVKgqG+OPzOIU3S31M=";
   };
 
   postPatch = ''
