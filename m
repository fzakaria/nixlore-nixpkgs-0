From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-navigator: 26.11.0 -> 26.11.1
Date: Thu, 26 Nov 2026 08:26:07 +0000
Message-ID: <593488.patch.da0441210c43@nixpkgs.nixlore.dev>
In-Reply-To: <593488@nixpkgs.nixlore.dev>
References: <593488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593488/commits/da0441210c4332b65f22734d8c1decaac611c799
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ansible/ansible-navigator/releases/tag/v26.11.1
---
 pkgs/by-name/an/ansible-navigator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansible-navigator/package.nix b/pkgs/by-name/an/ansible-navigator/package.nix
index 8e137a6faef0..9b6bb40b081b 100644
--- a/pkgs/by-name/an/ansible-navigator/package.nix
+++ b/pkgs/by-name/an/ansible-navigator/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ansible-navigator";
-  version = "26.11.0";
+  version = "26.11.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "ansible_navigator";
-    hash = "sha256-iBQ9dPJ2Hy7M8hAF6yVGPhuNzjR7WiIUPpZ9KgGiiF8=";
+    hash = "sha256-N6ndn0nRxq2GOQFxrQHZhAso29H9XVUI63ctSGgiJO8=";
   };
 
   build-system = with python3Packages; [
