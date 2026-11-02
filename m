From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kopf: 1.45.1 -> 1.45.2
Date: Mon, 02 Nov 2026 14:41:57 +0000
Message-ID: <582259.patch.c9477425abcc@nixpkgs.nixlore.dev>
In-Reply-To: <582259@nixpkgs.nixlore.dev>
References: <582259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582259/commits/c9477425abcc7f5b7c1f3c9163f7087ae4e56de8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kopf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix
index 270e2b001c10..597177df0365 100644
--- a/pkgs/development/python-modules/kopf/default.nix
+++ b/pkgs/development/python-modules/kopf/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kopf";
-  version = "1.45.1";
+  version = "1.45.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nolar";
     repo = "kopf";
     tag = finalAttrs.version;
-    hash = "sha256-ffBdauplO1WkrXcsJuCKBhlkXpoinFqRU24uSoDQIm0=";
+    hash = "sha256-UOZY6DpP9PmYuadlh6GcQzd95hR8nlLopeeoLq6IVp8=";
   };
 
   build-system = [
