From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomelcloudhome: 0.3.2 -> 0.3.3
Date: Mon, 07 Dec 2026 21:59:06 +0000
Message-ID: <598970.patch.21c006f3c478@nixpkgs.nixlore.dev>
In-Reply-To: <598970@nixpkgs.nixlore.dev>
References: <598970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598970/commits/21c006f3c478ef865adda4ef99838675a1f8be9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomelcloudhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomelcloudhome/default.nix b/pkgs/development/python-modules/aiomelcloudhome/default.nix
index d1553592937b..d86227546608 100644
--- a/pkgs/development/python-modules/aiomelcloudhome/default.nix
+++ b/pkgs/development/python-modules/aiomelcloudhome/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomelcloudhome";
-  version = "0.3.2";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "aiomelcloudhome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQcEas+svGxp9/qSPv4TiB15f2y25XtLsEr5dCtdpek=";
+    hash = "sha256-KlyCoCIl5/8dVcqlKR1cuQwvvMT5moAxw9LqlLa/2Xw=";
   };
 
   build-system = [ hatchling ];
