From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upnp-router-control: 0.3.5 -> 0.3.6
Date: Tue, 21 Apr 2026 12:34:00 +0000
Message-ID: <512077.patch.0a3aa492cc2a@nixpkgs.nixlore.dev>
In-Reply-To: <512077@nixpkgs.nixlore.dev>
References: <512077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512077/commits/0a3aa492cc2a49fc5db364800aa425777f20fa3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upnp-router-control/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upnp-router-control/package.nix b/pkgs/by-name/up/upnp-router-control/package.nix
index 79cd8b8566f0..c6b06303f5e9 100644
--- a/pkgs/by-name/up/upnp-router-control/package.nix
+++ b/pkgs/by-name/up/upnp-router-control/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "upnp-router-control";
-  version = "0.3.5";
+  version = "0.3.6";
 
   src = fetchzip {
     url = "https://launchpad.net/upnp-router-control/trunk/${finalAttrs.version}/+download/upnp-router-control-${finalAttrs.version}.tar.xz";
-    hash = "sha256-+yJzULNdzBkUw2EbHXoAbR9B/P0d6n8T7ojlYIrKgto=";
+    hash = "sha256-2vm6Rnn+V3V54W2xYDlMh7iFKNWfxxnDexlZdwS+8RA=";
   };
 
   nativeBuildInputs = [
