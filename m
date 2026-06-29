From: "Mukul Agarwal" <agarmukul23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] thorium-reader: format comment
Date: Mon, 29 Jun 2026 09:05:04 +0000
Message-ID: <536588.patch.640e8731f3d3@nixpkgs.nixlore.dev>
In-Reply-To: <536588@nixpkgs.nixlore.dev>
References: <536588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536588/commits/640e8731f3d36d44b58e166cf32ac8a4ce71948a
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/th/thorium-reader/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thorium-reader/package.nix b/pkgs/by-name/th/thorium-reader/package.nix
index 5fe5efed4472..e345900043fa 100644
--- a/pkgs/by-name/th/thorium-reader/package.nix
+++ b/pkgs/by-name/th/thorium-reader/package.nix
@@ -27,10 +27,9 @@ buildNpmPackage (finalAttrs: {
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-  # makeBinaryWrapper is preferred on Darwin since the OS may confuse itself
+  # makeBinaryWrapper is required on Darwin since MacOS is confuses itself
   # into thinking it needs Rosetta 2 if it encounters a non-MachO executable
-  # in a .app bundle
-
+  # in a .app bundle.
   # Simultaneously, we need makeShellWrapper on linux platforms to pass
   # electron-specific flags.
   nativeBuildInputs = [
