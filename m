From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whichllm: 0.5.15 -> 0.5.16
Date: Wed, 19 Aug 2026 12:23:32 +0000
Message-ID: <554281.patch.d51cffcdde88@nixpkgs.nixlore.dev>
In-Reply-To: <554281@nixpkgs.nixlore.dev>
References: <554281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554281/commits/d51cffcdde881854659eab98f1ad883adfef67be
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whichllm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
index bfe4a629b8ff..f8fa360eeace 100644
--- a/pkgs/by-name/wh/whichllm/package.nix
+++ b/pkgs/by-name/wh/whichllm/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whichllm";
-  version = "0.5.15";
+  version = "0.5.16";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "Andyyyy64";
     repo = "whichllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cP9/8Nl3jZJUW1zvyhEEjEHpEWAJ4m6yeGnjXpAkl9U=";
+    hash = "sha256-yi3XK1VvbUHpiXt0TNT0EiXdoHKl6xR9LgS+OTQvtbg=";
   };
 
   build-system = with python3Packages; [ hatchling ];
