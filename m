From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] libsForQt5.kxmlgui: unsplit bin output
Date: Sun, 08 Feb 2026 18:01:39 +0000
Message-ID: <488406.patch.ed0dbf1c1180@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406/commits/ed0dbf1c118055631b6f2e97c964509c712210c5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kxmlgui.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/kde-frameworks/kxmlgui.nix b/pkgs/development/libraries/kde-frameworks/kxmlgui.nix
index ac1a8273362c..c28c6642704b 100644
--- a/pkgs/development/libraries/kde-frameworks/kxmlgui.nix
+++ b/pkgs/development/libraries/kde-frameworks/kxmlgui.nix
@@ -17,6 +17,7 @@
 
 mkDerivation {
   pname = "kxmlgui";
+  outputs = [ "out" "dev" ];
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
     attica
