From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kerbwolf: 0.4.0 -> 1.1.0
Date: Fri, 06 Nov 2026 20:39:13 +0000
Message-ID: <584148.patch.f37c7c161caa@nixpkgs.nixlore.dev>
In-Reply-To: <584148@nixpkgs.nixlore.dev>
References: <584148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584148/commits/f37c7c161caad45b20c8863cb2428e43b0523780
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kerbwolf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kerbwolf/package.nix b/pkgs/by-name/ke/kerbwolf/package.nix
index 1070d723b1bb..264a44694381 100644
--- a/pkgs/by-name/ke/kerbwolf/package.nix
+++ b/pkgs/by-name/ke/kerbwolf/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "kerbwolf";
-  version = "0.4.0";
+  version = "1.1.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "StrongWind1";
     repo = "KerbWolf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZeczB/LgPe/F9MXfuF9bVYB0odnSRzV3FEkXNtN0BUM=";
+    hash = "sha256-OkqtvxmVoY+sRujn82J9QBVIpacW7QX8sjIBldHBSs0=";
   };
 
   build-system = with python3Packages; [ hatchling ];
