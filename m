From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.irm-kmi-api: 1.1.1 -> 1.2.0
Date: Mon, 12 Oct 2026 21:47:25 +0000
Message-ID: <573396.patch.b8942f2e677a@nixpkgs.nixlore.dev>
In-Reply-To: <573396@nixpkgs.nixlore.dev>
References: <573396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573396/commits/b8942f2e677afa33c32fea77fd84125e9f640596
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/irm-kmi-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/irm-kmi-api/default.nix b/pkgs/development/python-modules/irm-kmi-api/default.nix
index c37213c348c9..2a57df594151 100644
--- a/pkgs/development/python-modules/irm-kmi-api/default.nix
+++ b/pkgs/development/python-modules/irm-kmi-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "irm-kmi-api";
-  version = "1.1.1";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdejaegh";
     repo = "irm-kmi-api";
     tag = version;
-    hash = "sha256-RJMIXisgG4ybynsm7kCrN8zOU0EJv7a1Q74l+edxH/E=";
+    hash = "sha256-H1IEpGYpuBBsb4me6WBLJxAK8B8B4bhWNMpdTqYnJ6s=";
   };
 
   build-system = [ setuptools ];
