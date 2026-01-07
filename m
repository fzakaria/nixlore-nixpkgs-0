From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nmcli: 1.6.0 -> 1.7.0
Date: Wed, 07 Jan 2026 20:18:44 +0000
Message-ID: <477854.patch.ee0dced9506a@nixpkgs.nixlore.dev>
In-Reply-To: <477854@nixpkgs.nixlore.dev>
References: <477854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477854/commits/ee0dced9506adeb2ff5ce005f4d63e85cf2608f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nmcli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nmcli/default.nix b/pkgs/development/python-modules/nmcli/default.nix
index d893f645a985..2f16ca8d6947 100644
--- a/pkgs/development/python-modules/nmcli/default.nix
+++ b/pkgs/development/python-modules/nmcli/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "nmcli";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ushiboy";
     repo = "nmcli";
     tag = "v${version}";
-    hash = "sha256-F8cZvsW51dhE+KBKF0OKCTN0mDKOJBm1CEtn1MAa+gA=";
+    hash = "sha256-OQwvSg8IzBsZJgAAjoKvHyXBE/gSyhcvFLuEidqstzI=";
   };
 
   build-system = [
