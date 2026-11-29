From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioanylist: 1.0.2 -> 1.0.3
Date: Sun, 29 Nov 2026 04:11:20 +0000
Message-ID: <594875.patch.8369e9f90c54@nixpkgs.nixlore.dev>
In-Reply-To: <594875@nixpkgs.nixlore.dev>
References: <594875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594875/commits/8369e9f90c54442006e7401e975d781c8af269c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioanylist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioanylist/default.nix b/pkgs/development/python-modules/aioanylist/default.nix
index 5e8a46d5c4b0..d93b9a220ccd 100644
--- a/pkgs/development/python-modules/aioanylist/default.nix
+++ b/pkgs/development/python-modules/aioanylist/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioanylist";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BookCatKid";
     repo = "aioanylist";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LaDnPsjYbIumGmTBvh4TgwjDa7uA/BflP6bflOoGCg4=";
+    hash = "sha256-k+ZhiGJC1Aggdpgq1h5D/okJuD3fXsQpkz40OEohC4o=";
   };
 
   build-system = [ setuptools ];
