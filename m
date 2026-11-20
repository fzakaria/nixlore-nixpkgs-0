From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.infisicalsdk: 1.3.0 -> 1.4.1
Date: Fri, 20 Nov 2026 18:33:45 +0000
Message-ID: <590950.patch.1d75d5417d52@nixpkgs.nixlore.dev>
In-Reply-To: <590950@nixpkgs.nixlore.dev>
References: <590950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590950/commits/1d75d5417d5209d42f98976ba10643f82223b2c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/infisicalsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/infisicalsdk/default.nix b/pkgs/development/python-modules/infisicalsdk/default.nix
index f2878ba90a84..b24e3d49d23c 100644
--- a/pkgs/development/python-modules/infisicalsdk/default.nix
+++ b/pkgs/development/python-modules/infisicalsdk/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "infisicalsdk";
-  version = "1.3.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Infisical";
     repo = "python-sdk-official";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qj1Dpuqmv9utv9Ht6m1Pk0E0hYw1DPMW8/rk8VTnGR4=";
+    hash = "sha256-k2vBzF6bEZDcPlhY1jsYrK7NEAgsIlhLZX1BJIHNn3s=";
   };
 
   # fix version in setup.py AND pyproject.toml
