From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-navigator: 26.10.0 -> 26.11.0
Date: Sun, 15 Nov 2026 12:18:01 +0000
Message-ID: <588572.patch.4c0aebde8167@nixpkgs.nixlore.dev>
In-Reply-To: <588572@nixpkgs.nixlore.dev>
References: <588572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588572/commits/4c0aebde816740b7216d1fd1580b112630cf017f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-navigator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansible-navigator/package.nix b/pkgs/by-name/an/ansible-navigator/package.nix
index 395f8aecc2fa..8e137a6faef0 100644
--- a/pkgs/by-name/an/ansible-navigator/package.nix
+++ b/pkgs/by-name/an/ansible-navigator/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ansible-navigator";
-  version = "26.10.0";
+  version = "26.11.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "ansible_navigator";
-    hash = "sha256-7ib6s5I6ViQcWlTCNQ+noPMjwEp0gNyiQMtPcF8Udc0=";
+    hash = "sha256-iBQ9dPJ2Hy7M8hAF6yVGPhuNzjR7WiIUPpZ9KgGiiF8=";
   };
 
   build-system = with python3Packages; [
