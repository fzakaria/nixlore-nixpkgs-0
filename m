From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] pulseaudio: make note of libsndfile
Date: Tue, 29 Sep 2026 02:58:16 +0000
Message-ID: <568091.patch.4c37b3566a1a@nixpkgs.nixlore.dev>
In-Reply-To: <568091@nixpkgs.nixlore.dev>
References: <568091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568091/commits/4c37b3566a1af87ac80bc1fb9461e2e75671b204
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9bb397f0be1e662e2c0ecc2cf2aa1514cce72a78)
---
 pkgs/by-name/pu/pulseaudio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index cd0c87fcccff..f075112b6869 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libtool
-    libsndfile
+    libsndfile # TODO: unused when libOnly but required by meson config
     soxr
     speexdsp
     check
