From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lunatone-rest-api-client: 0.10.0 -> 0.10.2
Date: Sun, 20 Sep 2026 09:02:49 +0000
Message-ID: <565173.patch.f5f8c4a7a436@nixpkgs.nixlore.dev>
In-Reply-To: <565173@nixpkgs.nixlore.dev>
References: <565173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565173/commits/f5f8c4a7a43646f2fee46e2cffac1f2fa35a9401
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lunatone-rest-api-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lunatone-rest-api-client/default.nix b/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
index 770f3610d989..d77dd52a552a 100644
--- a/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
+++ b/pkgs/development/python-modules/lunatone-rest-api-client/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "lunatone-rest-api-client";
-  version = "0.10.0";
+  version = "0.10.2";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "lunatone-public";
     repo = "lunatone-rest-api-client";
     tag = "v${version}";
-    hash = "sha256-42PBibAZ6TyWFJV6Uyn/cugYnBE+JZkQDmgqXIx5xdU=";
+    hash = "sha256-QIyXyHQdRHgdV3r58i+1gzGUtiu7VZB1UPzIkoGdKZY=";
   };
 
   build-system = [ hatchling ];
