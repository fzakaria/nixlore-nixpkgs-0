From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyscale: 0.7.0 -> 0.8.0
Date: Sun, 09 Aug 2026 23:44:27 +0000
Message-ID: <550944.patch.1cb7763fa813@nixpkgs.nixlore.dev>
In-Reply-To: <550944@nixpkgs.nixlore.dev>
References: <550944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550944/commits/1cb7763fa8130de9066210adef86f4d9f80ede08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyscale/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyscale/default.nix b/pkgs/development/python-modules/cyscale/default.nix
index bbf686020d2e..7cab3bef478d 100644
--- a/pkgs/development/python-modules/cyscale/default.nix
+++ b/pkgs/development/python-modules/cyscale/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyscale";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "latent-to";
     repo = "cyscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vsicGsl5Mcpb3zXdPDLX6RdGeCn/fPwT2S5k1SdLDWk=";
+    hash = "sha256-UIInrmNiW/3KkHoVO1WhxLvSHBhycjvhkmXjGUGSCQw=";
   };
 
   build-system = [ setuptools ];
