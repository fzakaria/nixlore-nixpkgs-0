From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rocketchat-desktop: 4.19.1 -> 4.19.2
Date: Mon, 09 Nov 2026 13:51:05 +0000
Message-ID: <585475.patch.51899e2fae83@nixpkgs.nixlore.dev>
In-Reply-To: <585475@nixpkgs.nixlore.dev>
References: <585475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585475/commits/51899e2fae83b771852312716f08ceb9f8fa2f6d
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RocketChat/Rocket.Chat.Electron/releases/tag/4.19.2
(cherry picked from commit c78f8bf933bad1b378c6d96d653caa4c9770206d)
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index 14a63adf1ede..917ceb1aaf37 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocketchat-desktop";
-  version = "4.19.1";
+  version = "4.19.2";
 
   src = fetchFromGitHub {
     owner = "RocketChat";
     repo = "Rocket.Chat.Electron";
     tag = finalAttrs.version;
-    hash = "sha256-49rgPRWJDqlCn8a8pgkk6mktxx8hy2yLZgzm2HkCXn4=";
+    hash = "sha256-pBXZi+xkoYJJnDTa3wYO0RJxx/DJHVt1Tfbh9Yf1hXQ=";
   };
 
   patches = [
