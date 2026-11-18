From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kerbwolf: 1.1.0 -> 2.0.0
Date: Wed, 18 Nov 2026 22:50:01 +0000
Message-ID: <590136.patch.57f8695ce63a@nixpkgs.nixlore.dev>
In-Reply-To: <590136@nixpkgs.nixlore.dev>
References: <590136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590136/commits/57f8695ce63a762d6c0dbcc8e5b2808cb38852a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kerbwolf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kerbwolf/package.nix b/pkgs/by-name/ke/kerbwolf/package.nix
index da9658defb5c..9a1fb41e613b 100644
--- a/pkgs/by-name/ke/kerbwolf/package.nix
+++ b/pkgs/by-name/ke/kerbwolf/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "kerbwolf";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StrongWind1";
     repo = "KerbWolf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OkqtvxmVoY+sRujn82J9QBVIpacW7QX8sjIBldHBSs0=";
+    hash = "sha256-m55Cm1McesFcjbkrzfJcYf/KEiwDArXUZR0FK2+s1x4=";
   };
 
   build-system = with python3Packages; [ hatchling ];
