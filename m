From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tf-keras: 2.21.0 -> 2.22.0
Date: Mon, 30 Nov 2026 21:26:00 +0000
Message-ID: <595805.patch.eeec94652dd8@nixpkgs.nixlore.dev>
In-Reply-To: <595805@nixpkgs.nixlore.dev>
References: <595805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595805/commits/eeec94652dd877af56eec7c446a5250111f890aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tf-keras/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tf-keras/default.nix b/pkgs/development/python-modules/tf-keras/default.nix
index 5096b4a3c136..bbcc54a9e22d 100644
--- a/pkgs/development/python-modules/tf-keras/default.nix
+++ b/pkgs/development/python-modules/tf-keras/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "tf_keras";
     inherit (finalAttrs) version;
-    hash = "sha256-+a8PJUbNVTLeD656SB80ocoiU3N9TNEAD2txPccz93A=";
+    hash = "sha256-b3/dtkNY3dfN0PaM399/CILEP8iYVxabLkIgya4vi+I=";
   };
 
   build-system = [
