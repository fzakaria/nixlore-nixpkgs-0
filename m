From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.grandstream-home-api: 0.1.8 -> 0.1.9
Date: Thu, 10 Dec 2026 17:37:21 +0000
Message-ID: <600436.patch.3bdc8633603e@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/3bdc8633603e187948005c8efe48345735efd75b
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grandstream-home-api/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grandstream-home-api/default.nix b/pkgs/development/python-modules/grandstream-home-api/default.nix
index 0d950218d4d4..9dee435d4ec3 100644
--- a/pkgs/development/python-modules/grandstream-home-api/default.nix
+++ b/pkgs/development/python-modules/grandstream-home-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "grandstream-home-api";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtxu-gs";
     repo = "grandstream_home_api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YFyTn+zGidRbMCMM1scxOsRcA4jnuHtD+x7u8vpTBjA=";
+    hash = "sha256-sZLBQlsUyeej+t6avtDdITc5qVCcICMV7CG5ITdNP88=";
   };
 
   build-system = [ hatchling ];
