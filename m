From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blebox-uniapi: 2.5.9 -> 2.5.10
Date: Wed, 18 Nov 2026 09:43:42 +0000
Message-ID: <589855.patch.1ad609701177@nixpkgs.nixlore.dev>
In-Reply-To: <589855@nixpkgs.nixlore.dev>
References: <589855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589855/commits/1ad60970117707039e8cdc68b01d7cb2cc4107f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blebox-uniapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blebox-uniapi/default.nix b/pkgs/development/python-modules/blebox-uniapi/default.nix
index f239e2e553d9..e6c7a5ac2c19 100644
--- a/pkgs/development/python-modules/blebox-uniapi/default.nix
+++ b/pkgs/development/python-modules/blebox-uniapi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "blebox-uniapi";
-  version = "2.5.9";
+  version = "2.5.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blebox";
     repo = "blebox_uniapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DQccDHId+R9nokzbJ09PPu6vZ34rQEIIHffD3IvroQk=";
+    hash = "sha256-7Ry55tzAJNKgDp7vsQ5QbrSRmlKKxjJ9PtfPEmjw6C8=";
   };
 
   postPatch = ''
