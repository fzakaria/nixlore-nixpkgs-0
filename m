From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kubernetes-validate: 1.33.1 -> 1.34.0
Date: Mon, 22 Sep 2025 12:51:50 +0000
Message-ID: <445217.patch.706a66a02906@nixpkgs.nixlore.dev>
In-Reply-To: <445217@nixpkgs.nixlore.dev>
References: <445217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445217/commits/706a66a0290696234f980f9356f71429e49ba4e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubernetes-validate/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
index 2c9098ab25fa..5ace040de0e5 100644
--- a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
+++ b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
@@ -14,13 +14,13 @@
 }:
 buildPythonPackage rec {
   pname = "kubernetes-validate";
-  version = "1.33.1";
+  version = "1.34.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "kubernetes_validate";
     inherit version;
-    hash = "sha256-U2Nb9mpeBJASCa5/av8OjBnvoUXMmpCHI0TJKjE1Opk=";
+    hash = "sha256-g9LzFDkelnVli9BcKDNlP4eqVJML1vdZyYM1dJZn4OU=";
   };
 
   build-system = [
