From: "parth" <parth@mehrotra.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockbook-desktop: 26.11.12 -> 26.11.26
Date: Mon, 30 Nov 2026 15:34:19 +0000
Message-ID: <595621.patch.69214061cc34@nixpkgs.nixlore.dev>
In-Reply-To: <595621@nixpkgs.nixlore.dev>
References: <595621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595621/commits/69214061cc341dd581b36cf27e7a77f48081fd87
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
