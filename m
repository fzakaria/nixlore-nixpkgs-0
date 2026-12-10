From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grandstream-home-api: 0.1.8 -> 0.1.9
Date: Thu, 10 Dec 2026 07:40:12 +0000
Message-ID: <600205.patch.cbebda61f4e5@nixpkgs.nixlore.dev>
In-Reply-To: <600205@nixpkgs.nixlore.dev>
References: <600205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600205/commits/cbebda61f4e54ced9d2dea2570ac04c31508768a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210074012.WJOOm1wDYazTJ6Iw_h2hXMsEEg9lCd8Z7a3EpJGAfM8@z>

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
