From: "Sean Borg" <sean@seanborg.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] antimicrox: add wrapGAppsHook3
Date: Mon, 31 Aug 2026 10:24:05 +0000
Message-ID: <558342.patch.96ab668a5709@nixpkgs.nixlore.dev>
In-Reply-To: <558342@nixpkgs.nixlore.dev>
References: <558342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558342/commits/96ab668a5709bbfa213488fedb06915348468eb2
X-GitHub-Login: seam345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antimicrox/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/antimicrox/package.nix b/pkgs/by-name/an/antimicrox/package.nix
index dfbd5289ba25..ba7d137596e3 100644
--- a/pkgs/by-name/an/antimicrox/package.nix
+++ b/pkgs/by-name/an/antimicrox/package.nix
@@ -4,6 +4,7 @@
   cmake,
   kdePackages,
   pkg-config,
+  wrapGAppsHook3,
   itstool,
   udevCheckHook,
   SDL2,
@@ -30,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     itstool
     udevCheckHook
     libsForQt5.wrapQtAppsHook
+    wrapGAppsHook3
   ];
 
   buildInputs = [
