From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclip: 4.0.8 -> 4.1.1
Date: Wed, 04 Nov 2026 00:25:29 +0000
Message-ID: <582919.patch.3bc5b54d70d2@nixpkgs.nixlore.dev>
In-Reply-To: <582919@nixpkgs.nixlore.dev>
References: <582919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582919/commits/3bc5b54d70d245fd8cc6067ece1ff38febb9dbbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
index 8dbb4e3a67a3..62d46dabc340 100644
--- a/pkgs/by-name/rc/rclip/package.nix
+++ b/pkgs/by-name/rc/rclip/package.nix
@@ -7,7 +7,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rclip";
-  version = "4.0.8";
+  version = "4.1.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "yurijmikhalevich";
     repo = "rclip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gCTM37rR5KgUH0ST3MHglcxuZlQxS6AMspJqO8Qo+Zo=";
+    hash = "sha256-bmWNmVxCfZpX5ErZWzNa3hRThPW6qBAJ7lUhTLSkQwI=";
   };
 
   postPatch = ''
