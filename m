From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spigot: 20220606.eb585f8 -> 20240909.f158e08
Date: Tue, 23 Sep 2025 02:27:07 +0000
Message-ID: <445384.patch.d1dc6cabbb31@nixpkgs.nixlore.dev>
In-Reply-To: <445384@nixpkgs.nixlore.dev>
References: <445384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445384/commits/d1dc6cabbb3152247abe291914fab7b1474ff50d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spigot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spigot/package.nix b/pkgs/by-name/sp/spigot/package.nix
index 4b86a7b6beab..09c726871872 100644
--- a/pkgs/by-name/sp/spigot/package.nix
+++ b/pkgs/by-name/sp/spigot/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spigot";
-  version = "20220606.eb585f8";
+  version = "20240909.f158e08";
 
   src = fetchurl {
     url = "https://www.chiark.greenend.org.uk/~sgtatham/spigot/spigot-${finalAttrs.version}.tar.gz";
-    hash = "sha256-JyNNZo/HUPWv5rYtlNYp8Hl0C7i3yxEyKm+77ysN7Ao=";
+    hash = "sha256-8re4ubDgsTjc/WrE60b6eXBrGEJSKJTEXd/XMdJ79nM=";
   };
 
   nativeBuildInputs = [
