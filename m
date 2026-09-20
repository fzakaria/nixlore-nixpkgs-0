From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbus-signature-pyparsing: 0.4.1 -> 0.4.3
Date: Sun, 20 Sep 2026 07:37:47 +0000
Message-ID: <565162.patch.ebdbebaf5551@nixpkgs.nixlore.dev>
In-Reply-To: <565162@nixpkgs.nixlore.dev>
References: <565162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565162/commits/ebdbebaf5551012dad43758f47091220a9106ac6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbus-signature-pyparsing/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-signature-pyparsing/default.nix b/pkgs/development/python-modules/dbus-signature-pyparsing/default.nix
index a9405eae6715..532f329c855e 100644
--- a/pkgs/development/python-modules/dbus-signature-pyparsing/default.nix
+++ b/pkgs/development/python-modules/dbus-signature-pyparsing/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dbus-signature-pyparsing";
-  version = "0.4.1";
+  version = "0.4.3";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "stratis-storage";
     repo = "dbus-signature-pyparsing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+jY8kg3jBDpZr5doih3DiyUEcSskq7TgubmW3qdBoZM=";
+    hash = "sha256-3jfqZCLmBW3VxTot1nA5NNTYK4sS4t2iKjB+DisOfK0=";
   };
 
   build-system = [ setuptools ];
