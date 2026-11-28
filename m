From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.electrolux-group-developer-sdk: 0.7.0 -> 0.7.1
Date: Sat, 28 Nov 2026 00:53:32 +0000
Message-ID: <594410.patch.fe23c4d2db8b@nixpkgs.nixlore.dev>
In-Reply-To: <594410@nixpkgs.nixlore.dev>
References: <594410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594410/commits/fe23c4d2db8baf80838e827b84092eb796d23a54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/electrolux-group-developer-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix b/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix
index 2a29fc03b36f..2620c86d5df0 100644
--- a/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix
+++ b/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "electrolux-group-developer-sdk";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "electrolux-oss";
     repo = "electrolux-group-developer-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fUZFHV5PKyTehHq6PMtXOgvFm2m1OoY3Bw7XBf6Xxio=";
+    hash = "sha256-qZ/qdyKmsu3P5KOnB3dpzYhjux1DjUk/NyCVbP7Et/g=";
   };
 
   build-system = [ poetry-core ];
