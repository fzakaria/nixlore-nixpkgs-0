From: "kaashmonee" <kaashmonee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.sglang: 0.5.12.post1 -> 0.5.22
Date: Mon, 02 Nov 2026 02:35:53 +0000
Message-ID: <582056.patch.88617b4f3968@nixpkgs.nixlore.dev>
In-Reply-To: <582056@nixpkgs.nixlore.dev>
References: <582056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582056/commits/88617b4f3968d04fb3e9bac14537c47f6871edc1
X-GitHub-Login: kaashmonee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sglang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sglang/default.nix b/pkgs/development/python-modules/sglang/default.nix
index ae7158c0e6ec..fd2e39df9562 100644
--- a/pkgs/development/python-modules/sglang/default.nix
+++ b/pkgs/development/python-modules/sglang/default.nix
@@ -77,7 +77,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "sglang";
-  version = "0.5.12.post1";
+  version = "0.5.22";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -86,7 +86,7 @@ buildPythonPackage (finalAttrs: {
     owner = "sgl-project";
     repo = "sglang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0ce7w5x4RBNZYTLduGgDi6Pr1y3CehoTQmOLkGqvOok=";
+    hash = "sha256-m5RsZDPGsUZ81+W4OVHB4SyEoLss0FZGtx5PSjl3K8Y=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
