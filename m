From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kubernetes-validate: 1.36.0 -> 1.37.0
Date: Sun, 11 Oct 2026 13:05:01 +0000
Message-ID: <572804.patch.aec2258e906e@nixpkgs.nixlore.dev>
In-Reply-To: <572804@nixpkgs.nixlore.dev>
References: <572804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572804/commits/aec2258e906e8469aa608701b3860b9fa2b47f31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubernetes-validate/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
index 69492c5d538c..55a79f91a09c 100644
--- a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
+++ b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
@@ -14,13 +14,13 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "kubernetes-validate";
-  version = "1.36.0";
+  version = "1.37.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "kubernetes_validate";
     inherit (finalAttrs) version;
-    hash = "sha256-7b/S256ItXECmqFqsRFsZQKtK5YotnON051jkyP4RxU=";
+    hash = "sha256-CaJiCdPjLZesE+b4FZfAkxb+b3RzzdS9jbRAdZMN41c=";
   };
 
   build-system = [
