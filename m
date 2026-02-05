From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] krita: remove unused qt5 reference
Date: Thu, 05 Feb 2026 12:18:40 +0000
Message-ID: <487214.patch.dd67b3ef6fd5@nixpkgs.nixlore.dev>
In-Reply-To: <487214@nixpkgs.nixlore.dev>
References: <487214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487214/commits/dd67b3ef6fd5de32cc01f50edc3336fbbfa06919
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krita/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/kr/krita/package.nix b/pkgs/by-name/kr/krita/package.nix
index 53a447010169..6dc47408d0b4 100644
--- a/pkgs/by-name/kr/krita/package.nix
+++ b/pkgs/by-name/kr/krita/package.nix
@@ -1,6 +1,4 @@
 {
-  lib,
-  libsForQt5,
   symlinkJoin,
   krita-plugin-gmic,
   binaryPlugins ? [
