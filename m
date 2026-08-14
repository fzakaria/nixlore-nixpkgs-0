From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obliteratus: 0-unstable-2026-06-17 -> 0-unstable-2026-08-14
Date: Fri, 14 Aug 2026 08:43:29 +0000
Message-ID: <552590.patch.400020ceec0e@nixpkgs.nixlore.dev>
In-Reply-To: <552590@nixpkgs.nixlore.dev>
References: <552590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552590/commits/400020ceec0ee3f5e80bb322928842947ecb586c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obliteratus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obliteratus/package.nix b/pkgs/by-name/ob/obliteratus/package.nix
index bab9f30f17b4..1f0e9e073108 100644
--- a/pkgs/by-name/ob/obliteratus/package.nix
+++ b/pkgs/by-name/ob/obliteratus/package.nix
@@ -8,15 +8,15 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "obliteratus";
-  version = "0-unstable-2026-06-17";
+  version = "0-unstable-2026-08-14";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "elder-plinius";
     repo = "OBLITERATUS";
-    rev = "a5a1ffa5849b442cf188b3c03fd4de71ddf5bdcc";
-    hash = "sha256-IxIpUlVlZRzXan53mCCsH8AYg/ajNofSm56iUO9XPrg=";
+    rev = "2295ef3571f64dec95e3fb3e42036b35d2efa43d";
+    hash = "sha256-LgtJQrIrOvWyxZ0vtPwQfzA4GRPJDjcO+gTwFAUKBgo=";
   };
 
   build-system = with python3Packages; [ setuptools ];
