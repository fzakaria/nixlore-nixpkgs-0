From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] rxvt-unicode: remove outdated comment
Date: Thu, 05 Feb 2026 21:15:55 +0000
Message-ID: <487427.patch.273752f55e43@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/273752f55e435857a5fb3bce13324448e090596e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libXft upstream has emoji support since version 2.3.5
---
 pkgs/applications/terminal-emulators/rxvt-unicode/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index dada6d1e8545..129cd3817246 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -90,8 +90,6 @@ stdenv.mkDerivation {
     (
       if emojiSupport then
         [
-          # the required patches to libXft are in nixpkgs by default, see
-          # ../../../servers/x11/xorg/overrides.nix
           (fetchPatchFromAUR {
             name = "enable-wide-glyphs.patch";
             package = "rxvt-unicode-truecolor-wide-glyphs";
