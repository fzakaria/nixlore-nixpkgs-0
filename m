From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcoap: 4.3.5a -> 4.3.5b
Date: Sun, 16 Aug 2026 12:02:36 +0000
Message-ID: <553301.patch.c0b2a99aa006@nixpkgs.nixlore.dev>
In-Reply-To: <553301@nixpkgs.nixlore.dev>
References: <553301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553301/commits/c0b2a99aa0061950b533a081de8a902d0ee4d743
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7aed0ebbc1fc47cb2459b4dab1ca5e84fba0f429)
---
 pkgs/by-name/li/libcoap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcoap/package.nix b/pkgs/by-name/li/libcoap/package.nix
index 42f6f9aa811e..f6bfbbcc92d3 100644
--- a/pkgs/by-name/li/libcoap/package.nix
+++ b/pkgs/by-name/li/libcoap/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcoap";
-  version = "4.3.5a";
+  version = "4.3.5b";
   src = fetchFromGitHub {
     repo = "libcoap";
     owner = "obgm";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-mLVGIG2JkWMlnZOlLxFTZVGM0nF6q2PKJoEo0s4Vq54=";
+    hash = "sha256-QPRyySqUu3ZYcuhoJ7g49di66ZhVqYJacDP3wJgDEtY=";
   };
   nativeBuildInputs = [
     automake
