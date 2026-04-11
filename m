From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.bind: 1.0.1 -> 1.1.0
Date: Sat, 11 Apr 2026 18:24:15 +0000
Message-ID: <509047.patch.8bb4389e2be9@nixpkgs.nixlore.dev>
In-Reply-To: <509047@nixpkgs.nixlore.dev>
References: <509047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509047/commits/8bb4389e2be9e36077043f2327e9abdf7e0b888c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/bind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/bind/package.nix b/pkgs/by-name/oc/octodns/providers/bind/package.nix
index 23336323cdc0..cebea9984ade 100644
--- a/pkgs/by-name/oc/octodns/providers/bind/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/bind/package.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "octodns-bind";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-bind";
     tag = "v${version}";
-    hash = "sha256-ezLaNeqJoi3fcfwQFkiEyYUSlw7cTCikmv0qmPTzrvI=";
+    hash = "sha256-pqcG39iHXjlL5U2InSkg0J7nhQ0TUK8+aYh6UKddSGU=";
   };
 
   build-system = [
