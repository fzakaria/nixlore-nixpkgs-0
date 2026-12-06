From: "parth" <parth@mehrotra.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockbook-desktop: 26.11.12 -> 26.11.26
Date: Sun, 06 Dec 2026 00:12:27 +0000
Message-ID: <598139.patch.56c2f97cd6d6@nixpkgs.nixlore.dev>
In-Reply-To: <598139@nixpkgs.nixlore.dev>
References: <598139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598139/commits/56c2f97cd6d6f9539771456f0927e1a94a55bde6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69214061cc341dd581b36cf27e7a77f48081fd87)
---
 pkgs/by-name/lo/lockbook-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
index d8889ed95409..6dc5eeec2df9 100644
--- a/pkgs/by-name/lo/lockbook-desktop/package.nix
+++ b/pkgs/by-name/lo/lockbook-desktop/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lockbook-desktop";
-  version = "26.11.12";
+  version = "26.11.26";
 
   src = fetchFromGitHub {
     owner = "lockbook";
     repo = "lockbook";
     tag = finalAttrs.version;
-    hash = "sha256-/PXx03z42IXdhpMsowN3InRPltCSjuEO/YlyqFuFHng=";
+    hash = "sha256-eo0TjFGoW+4894qEwWaT3wYHt+nn8+vk6TUaDwpxOHw=";
   };
 
-  cargoHash = "sha256-+6LaZ8FvhHXB+Fs/xYipxxbt7RiF/AWjGqyaMMPVL0A=";
+  cargoHash = "sha256-lJRtyUhCM+Q1FN0MeB/vAcoiba75vjlT+DutzvHq15w=";
 
   nativeBuildInputs = [
     pkg-config
