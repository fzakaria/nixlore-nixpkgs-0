From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/43] dusklight: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:32 +0000
Message-ID: <579597.patch.1e6247632d45@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/1e6247632d45f1775b7099a89d5828bd0a6f698a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/du/dusklight/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/du/dusklight/package.nix b/pkgs/by-name/du/dusklight/package.nix
index d6f4cfb9b4d5..019a73657e69 100644
--- a/pkgs/by-name/du/dusklight/package.nix
+++ b/pkgs/by-name/du/dusklight/package.nix
@@ -197,6 +197,9 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 \
       ../platforms/freedesktop/dev.twilitrealm.dusk.desktop \
       $out/share/applications/dev.twilitrealm.dusk.desktop
+    install -Dm644 \
+      ../platforms/freedesktop/dev.twilitrealm.dusk.metainfo.xml \
+      $out/share/metainfo/dev.twilitrealm.dusk.metainfo.xml
 
     for size in 16x16 32x32 48x48 64x64 128x128 256x256 512x512 1024x1024; do
       install -Dm644 \
