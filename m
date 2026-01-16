From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-mermaid: 2.1.0 -> 2.1.1
Date: Fri, 16 Jan 2026 01:31:22 +0000
Message-ID: <480552.patch.f07b37fc1212@nixpkgs.nixlore.dev>
In-Reply-To: <480552@nixpkgs.nixlore.dev>
References: <480552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480552/commits/f07b37fc12123f3caebefcfbabcbbfc50c7378c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-mermaid/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
index bfc7cd89560b..9ce7c70f7da0 100644
--- a/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sphinxcontrib-mermaid";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "sphinxcontrib_mermaid";
-    hash = "sha256-E8X5rDlctqv0A+yjTiKNyfs6MMnZYNvz5A6ajO+WlUk=";
+    hash = "sha256-+NfxsvCtabfr3Vy/Uy+07hB4k7U3O8LQ6WNAicCyz+4=";
   };
 
   build-system = [ hatchling ];
