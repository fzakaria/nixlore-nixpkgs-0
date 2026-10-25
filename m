From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ki: fix build
Date: Sun, 25 Oct 2026 22:16:55 +0000
Message-ID: <578994.patch.964effa13dd8@nixpkgs.nixlore.dev>
In-Reply-To: <578994@nixpkgs.nixlore.dev>
References: <578994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578994/commits/964effa13dd8b961ec4938b27e282d26acb8bd8b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/ki/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ki/ki/package.nix b/pkgs/by-name/ki/ki/package.nix
index 3e8eb657e9b9..1a372d1407a0 100644
--- a/pkgs/by-name/ki/ki/package.nix
+++ b/pkgs/by-name/ki/ki/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   python3Packages,
   anki,
+  gitMinimal,
 }:
 
 python3Packages.buildPythonApplication {
@@ -50,6 +51,7 @@ python3Packages.buildPythonApplication {
     loguru
     pytest-mock
     pytestCheckHook
+    gitMinimal
   ];
 
   disabledTests = [
