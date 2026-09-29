From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flac: add strictDeps and __structuredAttrs
Date: Tue, 29 Sep 2026 03:14:20 +0000
Message-ID: <568096.patch.8ef7acd7a841@nixpkgs.nixlore.dev>
In-Reply-To: <568096@nixpkgs.nixlore.dev>
References: <568096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568096/commits/8ef7acd7a8413fa2e3e563c403e8e6353407860d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ef343971d7fea28b69ae335ce32ed12799a0ac6)
---
 pkgs/by-name/fl/flac/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index bfcf6ba53360..6dea3a1c409e 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "trivialautovarinit" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
