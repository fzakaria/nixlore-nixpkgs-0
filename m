From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frida-tools: 14.5.0 -> 14.5.2
Date: Wed, 21 Jan 2026 21:35:01 +0000
Message-ID: <482429.patch.a535c26c4fbf@nixpkgs.nixlore.dev>
In-Reply-To: <482429@nixpkgs.nixlore.dev>
References: <482429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482429/commits/a535c26c4fbfb29ac4edca6cbda32de15961a172
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frida-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frida-tools/package.nix b/pkgs/by-name/fr/frida-tools/package.nix
index 88586511804c..e71b246d81ef 100644
--- a/pkgs/by-name/fr/frida-tools/package.nix
+++ b/pkgs/by-name/fr/frida-tools/package.nix
@@ -6,13 +6,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "frida-tools";
-  version = "14.5.0";
+  version = "14.5.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "frida_tools";
-    hash = "sha256-Wdjx0NDGojpaycHcgXp+UiBsiAoR3V3UaWw9948HWZ0=";
+    hash = "sha256-yan13hoxurv8cUzvBW8iEmhedSOms+lTLpOmlJFbz9U=";
   };
 
   build-system = with python3Packages; [
