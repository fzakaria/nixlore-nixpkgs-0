From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiopnsense: 1.4.1 -> 1.6.2
Date: Wed, 02 Dec 2026 12:40:04 +0000
Message-ID: <596585.patch.d19bff34f046@nixpkgs.nixlore.dev>
In-Reply-To: <596585@nixpkgs.nixlore.dev>
References: <596585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596585/commits/d19bff34f0468d96dc75b082d29b896d0d4060cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopnsense/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopnsense/default.nix b/pkgs/development/python-modules/aiopnsense/default.nix
index a14311163aa4..e4f5ee5decf2 100644
--- a/pkgs/development/python-modules/aiopnsense/default.nix
+++ b/pkgs/development/python-modules/aiopnsense/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiopnsense";
-  version = "1.4.1";
+  version = "1.6.2";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Snuffy2";
     repo = "aiopnsense";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ov0nKGz4MwTDxyvQokftQoGVpPrWBEvcpy4f2QQ66OM=";
+    hash = "sha256-ZXmb4hjrqNHeqYAFhVGgzd1s1MvUQ7vDsZf+Ecr5Jxg=";
   };
 
   build-system = [ setuptools ];
