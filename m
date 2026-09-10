From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kdePackages.plasma-wayland-protocols: 1.21.0 -> 1.23.0
Date: Thu, 10 Sep 2026 17:07:35 +0000
Message-ID: <561955.patch.102e1171e4bc@nixpkgs.nixlore.dev>
In-Reply-To: <561955@nixpkgs.nixlore.dev>
References: <561955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561955/commits/102e1171e4bcef1ee2d9dce43932c8b0608aea76
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/plasma-wayland-protocols/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/plasma-wayland-protocols/default.nix b/pkgs/kde/misc/plasma-wayland-protocols/default.nix
index e60ca8416764..2e830245417f 100644
--- a/pkgs/kde/misc/plasma-wayland-protocols/default.nix
+++ b/pkgs/kde/misc/plasma-wayland-protocols/default.nix
@@ -5,11 +5,11 @@
 }:
 mkKdeDerivation rec {
   pname = "plasma-wayland-protocols";
-  version = "1.21.0";
+  version = "1.23.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/plasma-wayland-protocols/plasma-wayland-protocols-${version}.tar.xz";
-    hash = "sha256-aYp7KLcRJwMU45biSK6GCHz+rtATcgCQY5lb5uHchbo=";
+    hash = "sha256-FsWtkXveLteVlC2sunZlSBndxqFWaEIyXvNOC1U+8Tg=";
   };
 
   meta.license = with lib.licenses; [
