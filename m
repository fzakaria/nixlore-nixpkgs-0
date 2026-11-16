From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godevccu: 0.10.1 -> 0.13.0
Date: Mon, 16 Nov 2026 16:35:46 +0000
Message-ID: <589087.patch.ac8f7975d8ef@nixpkgs.nixlore.dev>
In-Reply-To: <589087@nixpkgs.nixlore.dev>
References: <589087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589087/commits/ac8f7975d8ef8c322e19aad0c1a01bb3fef857fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godevccu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/godevccu/package.nix b/pkgs/by-name/go/godevccu/package.nix
index 4fe158a46b75..7986f55a8bed 100644
--- a/pkgs/by-name/go/godevccu/package.nix
+++ b/pkgs/by-name/go/godevccu/package.nix
@@ -7,14 +7,14 @@
 
 buildGo127Module (finalAttrs: {
   pname = "godevccu";
-  version = "0.10.1";
+  version = "0.13.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "godevccu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S+hcvHnXoDRDUyLveSKbH/qaLs/+P7SradDextLcHZE=";
+    hash = "sha256-rGgFJW7RxMYavy156o2/a0j/5p5Zt28Js6+32Ooobrw=";
   };
 
   vendorHash = null;
