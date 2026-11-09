From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rocketchat-desktop: 4.19.0 -> 4.19.1
Date: Mon, 09 Nov 2026 13:51:04 +0000
Message-ID: <585475.patch.083b66d55a9b@nixpkgs.nixlore.dev>
In-Reply-To: <585475@nixpkgs.nixlore.dev>
References: <585475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585475/commits/083b66d55a9baf317a5bc9d5d8d13d7206035eb4
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RocketChat/Rocket.Chat.Electron/releases/tag/4.19.1
(cherry picked from commit c72ba9099c8467e173a99088e65b31d90e3ea29d)
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index e33eef4972b1..14a63adf1ede 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocketchat-desktop";
-  version = "4.19.0";
+  version = "4.19.1";
 
   src = fetchFromGitHub {
     owner = "RocketChat";
     repo = "Rocket.Chat.Electron";
     tag = finalAttrs.version;
-    hash = "sha256-VbOmB+O7HjccdSup90DGirsVh4X4hjp2kgiI9uAv99w=";
+    hash = "sha256-49rgPRWJDqlCn8a8pgkk6mktxx8hy2yLZgzm2HkCXn4=";
   };
 
   patches = [
