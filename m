From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2: 2.14.5 -> 2.15.0
Date: Tue, 16 Sep 2025 00:02:08 +0000
Message-ID: <443290.patch.21a7076ca5c5@nixpkgs.nixlore.dev>
In-Reply-To: <443290@nixpkgs.nixlore.dev>
References: <443290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443290/commits/21a7076ca5c59707c2b1dc8ece0ddb8c12f6c25e
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libxml2/-/releases/v2.14.6
https://gitlab.gnome.org/GNOME/libxml2/-/releases/v2.15.0
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/libraries/libxml2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 52889102febc..f5fb6481c85f 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -43,13 +43,13 @@ let
       };
     };
     libxml2 = callPackage ./common.nix {
-      version = "2.14.5";
+      version = "2.15.0";
       src = fetchFromGitLab {
         domain = "gitlab.gnome.org";
         owner = "GNOME";
         repo = "libxml2";
         tag = "v${packages.libxml2.version}";
-        hash = "sha256-vxKlw8Kz+fgUP6bhWG2+4346WJVzqG0QvPG/BT7RftQ=";
+        hash = "sha256-jumHSiIMDzqG2hvPUdcBP8LsszcU+loOY+vqEh/0Yqo=";
       };
       extraMeta = {
         maintainers = with lib.maintainers; [
