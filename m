From: "imApeki" <iamapeki9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] snake: init at 0.1.0
Date: Fri, 13 Mar 2026 18:23:24 +0000
Message-ID: <499637.patch.0b6a16c4f0fb@nixpkgs.nixlore.dev>
In-Reply-To: <499637@nixpkgs.nixlore.dev>
References: <499637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499637/commits/0b6a16c4f0fb19c28ae594c09a5b37348367ce38
X-GitHub-Login: imApeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snake/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snake/package.nix b/pkgs/by-name/sn/snake/package.nix
index ed254a7aa6ca..5e6e80149557 100644
--- a/pkgs/by-name/sn/snake/package.nix
+++ b/pkgs/by-name/sn/snake/package.nix
@@ -17,9 +17,9 @@ rustPlatform.buildRustPackage rec {
     description = "TUI snake game with menu, highscores, obstacles and adaptive terminal size";
     longDescription = ''
       A terminal snake game featuring an animated main menu, persistent
-      highscores, periodic obstacles, adaptive field size that adjusts to your
-      terminal dimensions, and support for any keyboard layout (QWERTY,
-      ЙЦУКЕН, QWERTZ, AZERTY, etc.).
+      highscores, periodic obstacles, adaptive field size that adjusts to
+      your terminal dimensions, and support for any keyboard layout
+      (QWERTY, ЙЦУКЕН, QWERTZ, AZERTY, etc.).
     '';
     homepage = "https://github.com/imApeki/snake"\;
     license = lib.licenses.mit;
