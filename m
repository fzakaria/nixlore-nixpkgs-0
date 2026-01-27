From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-openstackclient: 8.2.0 -> 8.3.0
Date: Tue, 27 Jan 2026 00:29:57 +0000
Message-ID: <484233.patch.b2dcd52c7235@nixpkgs.nixlore.dev>
In-Reply-To: <484233@nixpkgs.nixlore.dev>
References: <484233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484233/commits/b2dcd52c7235207e7d8bfeb7053f85667c4c479a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-openstackclient/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index e981bc874b27..4641d32ffa59 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -34,13 +34,13 @@
 
 buildPythonPackage rec {
   pname = "python-openstackclient";
-  version = "8.2.0";
+  version = "8.3.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_openstackclient";
     inherit version;
-    hash = "sha256-1hKvGN/GbMjzHmzpZpC2wnOt6KJA7EC39INaiJb7vgE=";
+    hash = "sha256-zHsy5F8Lju2SFeAhiuoCUmYZpeewaCsngXaRNK/Xb/g=";
   };
 
   build-system = [
