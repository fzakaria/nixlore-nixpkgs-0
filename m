From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioruckus: 0.47.0 -> 0.49
Date: Tue, 15 Sep 2026 12:03:28 +0000
Message-ID: <563560.patch.164a0d43166e@nixpkgs.nixlore.dev>
In-Reply-To: <563560@nixpkgs.nixlore.dev>
References: <563560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563560/commits/164a0d43166eb9e6af94cd406ed0824344dddb5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioruckus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioruckus/default.nix b/pkgs/development/python-modules/aioruckus/default.nix
index 94e648aa25b8..6b2382425f95 100644
--- a/pkgs/development/python-modules/aioruckus/default.nix
+++ b/pkgs/development/python-modules/aioruckus/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioruckus";
-  version = "0.47.0";
+  version = "0.49";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ms264556";
     repo = "aioruckus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tfoMjZbQ/8uzTHka//LAwUZZuPuqSmPyuYqFr2TVPxY=";
+    hash = "sha256-z3OmAwnm+3DUhsD7bD4fuMzy0+uN56xO9WYajteqtyw=";
   };
 
   build-system = [
