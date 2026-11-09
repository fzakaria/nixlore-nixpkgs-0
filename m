From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rocketchat-desktop: 4.19.2 -> 4.19.3
Date: Mon, 09 Nov 2026 13:51:06 +0000
Message-ID: <585475.patch.0d59be726aa7@nixpkgs.nixlore.dev>
In-Reply-To: <585475@nixpkgs.nixlore.dev>
References: <585475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585475/commits/0d59be726aa7411e2199d27645192fafe34f1807
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RocketChat/Rocket.Chat.Electron/releases/tag/4.19.3
(cherry picked from commit 2ed9d4e352fb03db9c1a72496ba82f273383f992)
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index 917ceb1aaf37..5892c62b48d8 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocketchat-desktop";
-  version = "4.19.2";
+  version = "4.19.3";
 
   src = fetchFromGitHub {
     owner = "RocketChat";
     repo = "Rocket.Chat.Electron";
     tag = finalAttrs.version;
-    hash = "sha256-pBXZi+xkoYJJnDTa3wYO0RJxx/DJHVt1Tfbh9Yf1hXQ=";
+    hash = "sha256-7othpjdS+bHtSY8FDVC53jvHfBfSIROEXrPpOo31uFQ=";
   };
 
   patches = [
