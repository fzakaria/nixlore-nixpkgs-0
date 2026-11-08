From: "Davide Della Giustina" <davide@dellagiustina.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sentry-sdk: 2.70.0 -> 2.74.0
Date: Sun, 08 Nov 2026 12:22:06 +0000
Message-ID: <584928.patch.587e98d4e745@nixpkgs.nixlore.dev>
In-Reply-To: <584928@nixpkgs.nixlore.dev>
References: <584928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584928/commits/587e98d4e745a1b43424e586ff247c597971f3bc
X-GitHub-Login: davidedellagiustina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sentry-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index edfa09c1c88e..89627e311e8d 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -69,14 +69,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sentry-sdk";
-  version = "2.70.0";
+  version = "2.74.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "sentry-python";
     tag = finalAttrs.version;
-    hash = "sha256-8BpCtmzlW7eO6KKeFiqWZhjQBgaU4EnZtKuHTsf9Ea8=";
+    hash = "sha256-LB8u5yuI47if9rsW9w0d/UsPtj2/6b9yvziaqqxp68E=";
   };
 
   postPatch = ''
