From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3a: 2.4.0 -> 2.4.1
Date: Wed, 04 Nov 2026 17:18:29 +0000
Message-ID: <583246.patch.2eb389e0fea8@nixpkgs.nixlore.dev>
In-Reply-To: <583246@nixpkgs.nixlore.dev>
References: <583246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583246/commits/2eb389e0fea895210a936b3b6ef16fbe0b2bdf95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3a/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/i3/i3a/package.nix b/pkgs/by-name/i3/i3a/package.nix
index 5f1bdc044301..672091facc67 100644
--- a/pkgs/by-name/i3/i3a/package.nix
+++ b/pkgs/by-name/i3/i3a/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "i3a";
-  version = "2.4.0";
+  version = "2.4.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-BcGAFFq3UEj4o7nNQ9aStueKmeDNIqSIqkYWhs2Tnqg=";
+    hash = "sha256-1xK2zau675gTWdEcOicBX3CxfenNnukuVXVA6FZpI+E=";
   };
 
   build-system = [
