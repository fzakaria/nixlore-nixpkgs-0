From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.grpcio-tools: 1.84.0 -> 1.84.1
Date: Thu, 22 Oct 2026 23:26:06 +0000
Message-ID: <577567.patch.09c284233f47@nixpkgs.nixlore.dev>
In-Reply-To: <577567@nixpkgs.nixlore.dev>
References: <577567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577567/commits/09c284233f4751724d15d6380b97e712dca0ae1e
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
index 82623084dfed..6100c9f5cb33 100644
--- a/pkgs/development/python-modules/grpcio-tools/default.nix
+++ b/pkgs/development/python-modules/grpcio-tools/default.nix
@@ -13,13 +13,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-tools";
-  version = "1.84.0";
+  version = "1.84.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "grpcio_tools";
     inherit version;
-    hash = "sha256-IQrFrJgDVpSQ7DNXS36ZW8CHgVsA2bd34BNMq17Zo3k=";
+    hash = "sha256-yooybfNEESfWcJ2ZJ3SES7SW2zCwj3btXRqRIIngPyw=";
   };
 
   postPatch = ''
