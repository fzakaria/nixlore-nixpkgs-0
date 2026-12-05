From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-tkinter-loop: 0.10.4 -> 0.10.5
Date: Sat, 05 Dec 2026 10:27:25 +0000
Message-ID: <597878.patch.ba9eabadd340@nixpkgs.nixlore.dev>
In-Reply-To: <597878@nixpkgs.nixlore.dev>
References: <597878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597878/commits/ba9eabadd3403bfd4b4c58287310f93286e3523c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/async-tkinter-loop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/async-tkinter-loop/default.nix b/pkgs/development/python-modules/async-tkinter-loop/default.nix
index 0496652ffa83..f27e3885ee7f 100644
--- a/pkgs/development/python-modules/async-tkinter-loop/default.nix
+++ b/pkgs/development/python-modules/async-tkinter-loop/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "async-tkinter-loop";
-  version = "0.10.4";
+  version = "0.10.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "async_tkinter_loop";
-    hash = "sha256-y4gDOXXk4z1gAQVeB+/gOzia4SfICJiXV47pdaEQRp4=";
+    hash = "sha256-o5p6duah7hJiYmGxTN0LalFDE5aK744aZ8RZi8VLAI8=";
   };
 
   nativeBuildInputs = [
