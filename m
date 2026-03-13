From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcc: 9.4.3 -> 9.5.1
Date: Fri, 13 Mar 2026 20:41:13 +0000
Message-ID: <499668.patch.5e6ab4e2ffc6@nixpkgs.nixlore.dev>
In-Reply-To: <499668@nixpkgs.nixlore.dev>
References: <499668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499668/commits/5e6ab4e2ffc68f00cce815b3cbcd14af4970a6f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
index 9d1e6d84ae9b..ef7fb9886e8d 100644
--- a/pkgs/by-name/kc/kcc/package.nix
+++ b/pkgs/by-name/kc/kcc/package.nix
@@ -15,14 +15,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "kcc";
-  version = "9.4.3";
+  version = "9.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ciromattia";
     repo = "kcc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TBQ7v63zti+KgaFCFgoIOMIhYaLnU3JH1YU52+idIQQ=";
+    hash = "sha256-4obDmzGyGeNQHEvF/2O+XgT4ivwM5irMN8BtZ1BT90E=";
   };
 
   nativeBuildInputs = [
