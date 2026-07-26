From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coredis: 6.7.0 -> 6.9.0
Date: Sun, 26 Jul 2026 22:22:39 +0000
Message-ID: <546100.patch.c6c40b9eb3b1@nixpkgs.nixlore.dev>
In-Reply-To: <546100@nixpkgs.nixlore.dev>
References: <546100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546100/commits/c6c40b9eb3b10a6ef19498f98eea67f657fa56ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coredis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
index 883401023841..d357e12f1112 100644
--- a/pkgs/development/python-modules/coredis/default.nix
+++ b/pkgs/development/python-modules/coredis/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coredis";
-  version = "6.7.0";
+  version = "6.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alisaifee";
     repo = "coredis";
     tag = finalAttrs.version;
-    hash = "sha256-1Ks8rfOaz7rZruzp1k3V7UHCtckzomvA76+QRS7RlZo=";
+    hash = "sha256-gjOJnul3en+5FWHaJceCBqKouvfDT/4mfduuqCWf5Q0=";
   };
 
   postPatch = ''
