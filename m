From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioproxmox: 0.1.5 -> 0.2.1
Date: Sat, 28 Nov 2026 00:41:26 +0000
Message-ID: <594407.patch.c42392ec43e4@nixpkgs.nixlore.dev>
In-Reply-To: <594407@nixpkgs.nixlore.dev>
References: <594407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594407/commits/c42392ec43e407324a69b1b59bf8b33e2bc97e46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioproxmox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioproxmox/default.nix b/pkgs/development/python-modules/aioproxmox/default.nix
index f9a16050eb8c..b28c698941c3 100644
--- a/pkgs/development/python-modules/aioproxmox/default.nix
+++ b/pkgs/development/python-modules/aioproxmox/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioproxmox";
-  version = "0.1.5";
+  version = "0.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "compatech";
     repo = "aioproxmox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6ZfYZobh2CspIqzaJ5bmkFlONnavukeAs6SNzFzihl4=";
+    hash = "sha256-atqcJZUF4gbRXXah4V4wVm4MidPEbvPHqkWP8Ay4yCM=";
   };
 
   postPatch = ''
