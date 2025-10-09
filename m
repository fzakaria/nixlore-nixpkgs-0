From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.pop-shell: 1.2.0-unstable-2025-07-09 -> 1.2.0-unstable-2025-10-01
Date: Thu, 09 Oct 2025 14:09:51 +0000
Message-ID: <450302.patch.000f78605d08@nixpkgs.nixlore.dev>
In-Reply-To: <450302@nixpkgs.nixlore.dev>
References: <450302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450302/commits/000f78605d08fac1c2ed5d74286f1d10e69f53c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/pop-shell/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
index 09a9ac05db2c..d90a78415ef2 100644
--- a/pkgs/desktops/gnome/extensions/pop-shell/default.nix
+++ b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "gnome-shell-extension-pop-shell";
-  version = "1.2.0-unstable-2025-07-09";
+  version = "1.2.0-unstable-2025-10-01";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "shell";
-    rev = "6fd8c039a081e8ad7bbd40ef7883ec6e5fc2a3f8";
-    hash = "sha256-3zIbfjaJSUbPmUVppoSBWviQWQvykaT1qw9uQvcXmvM=";
+    rev = "3cb093b8e6a36c48dd5e84533dc874ea74cd8a9e";
+    hash = "sha256-FNNc3RY+x6y4bRU9BCUcQdzkG6iM8kKeRGkziQrTUM0=";
   };
 
   nativeBuildInputs = [
