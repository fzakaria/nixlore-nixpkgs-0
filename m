From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: 1.54.1 -> 1.54.3
Date: Mon, 15 Dec 2025 12:52:18 +0000
Message-ID: <471019.patch.fc9241092a4c@nixpkgs.nixlore.dev>
In-Reply-To: <471019@nixpkgs.nixlore.dev>
References: <471019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471019/commits/fc9241092a4c6dc2bc10d0532dd224568bdfda1d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/raw/1.54.3/NEWS
Diff: https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/compare/1.54.1...1.54.3
(cherry picked from commit 403d46a327f1a1c3d99ad187fe74f22f9c384dea)
---
 pkgs/by-name/ne/networkmanager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index 16f1b80d9eb6..e814fd6ce5ee 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -64,11 +64,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "networkmanager";
-  version = "1.54.1";
+  version = "1.54.3";
 
   src = fetchurl {
     url = "https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/releases/${finalAttrs.version}/downloads/NetworkManager-${finalAttrs.version}.tar.xz";
-    hash = "sha256-APPwvhKsTUhY6/FSQwuS3vFXSAP/YQf378dkoFbUxMc=";
+    hash = "sha256-z0/vw76WgCxaTas+aQvcTOTHglGVTvChtlAm2IZwmYk=";
   };
 
   outputs = [
