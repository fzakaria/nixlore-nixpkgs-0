From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresplit: 0-unstable-2025-10-02 -> 0-unstable-2025-10-15
Date: Wed, 15 Oct 2025 23:37:02 +0000
Message-ID: <452409.patch.784880154a7d@nixpkgs.nixlore.dev>
In-Reply-To: <452409@nixpkgs.nixlore.dev>
References: <452409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452409/commits/784880154a7d9869860db4f2a870435e333c2fe3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresplit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index c2bbfefda222..5edd5ba5ac07 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "libresplit";
-  version = "0-unstable-2025-10-02";
+  version = "0-unstable-2025-10-15";
 
   src = fetchFromGitHub {
     owner = "wins1ey";
     repo = "LibreSplit";
-    rev = "0cb1b5d3eff0245fda17f734388eee609b9a4416";
-    hash = "sha256-3DK+6pK0jSxy5s80u4lweMyiywknJPEG4rovhOPG4go=";
+    rev = "7628922ba2c6b6a9e6d6d144b55d20479d7ceeb3";
+    hash = "sha256-3UXDHmcW6lxXGno5ijG6OlQ58F1z/J2O8S1y2O+7+p4=";
   };
 
   nativeBuildInputs = [
