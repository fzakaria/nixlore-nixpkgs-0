From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wsgidav: 4.4.0 -> 4.4.1
Date: Thu, 19 Nov 2026 07:21:34 +0000
Message-ID: <590262.patch.c52b9cf639b1@nixpkgs.nixlore.dev>
In-Reply-To: <590262@nixpkgs.nixlore.dev>
References: <590262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590262/commits/c52b9cf639b1c8d9f431f536227cce7b06e6f7ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wsgidav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wsgidav/default.nix b/pkgs/development/python-modules/wsgidav/default.nix
index 0064f621a69e..4249a204a858 100644
--- a/pkgs/development/python-modules/wsgidav/default.nix
+++ b/pkgs/development/python-modules/wsgidav/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wsgidav";
-  version = "4.4.0";
+  version = "4.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mar10";
     repo = "wsgidav";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VRndRDgVSCcj9QoqJ8i/nswqTfmVr1D98uU6LZRnASk=";
+    hash = "sha256-3JyHWQUIzNlxJkNK7JKMYjagmffK0JRk/xrV/DbUCoM=";
   };
 
   pythonRelaxDeps = [ "bcrypt" ];
