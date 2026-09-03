From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beancount-black: 1.0.5 -> 1.0.6
Date: Thu, 03 Sep 2026 12:39:00 +0000
Message-ID: <559518.patch.b20e26e2c8ab@nixpkgs.nixlore.dev>
In-Reply-To: <559518@nixpkgs.nixlore.dev>
References: <559518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559518/commits/b20e26e2c8ab9248b040bf9b5148e16b2e53be7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beancount-black/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beancount-black/default.nix b/pkgs/development/python-modules/beancount-black/default.nix
index 91f9bc12a3b1..10b7ffa7481c 100644
--- a/pkgs/development/python-modules/beancount-black/default.nix
+++ b/pkgs/development/python-modules/beancount-black/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "beancount-black";
-  version = "1.0.5";
+  version = "1.0.6";
 
   pyproject = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "LaunchPlatform";
     repo = "beancount-black";
     tag = finalAttrs.version;
-    hash = "sha256-vo11mlgDhyc8YFnULJ4AFrANWmGpAMNX5jJ6QaUNqk0=";
+    hash = "sha256-fi6HCPgjQUC2PDYlpcB9rDDzDJ6wb1GyVNQWnx92hkA=";
   };
 
   buildInputs = [ poetry-core ];
