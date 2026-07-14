From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwd: 1.0.9 -> 1.0.10
Date: Tue, 14 Jul 2026 19:27:52 +0000
Message-ID: <541916.patch.af5c1d810b90@nixpkgs.nixlore.dev>
In-Reply-To: <541916@nixpkgs.nixlore.dev>
References: <541916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541916/commits/af5c1d810b90218ded156b6b5e52d07a31656ccd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xw/xwd/package.nix b/pkgs/by-name/xw/xwd/package.nix
index 0dc9ed5425ad..7735e8fc1cc2 100644
--- a/pkgs/by-name/xw/xwd/package.nix
+++ b/pkgs/by-name/xw/xwd/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xwd";
-  version = "1.0.9";
+  version = "1.0.10";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "xwd";
     tag = "xwd-${finalAttrs.version}";
-    hash = "sha256-cEKm0c50qwWzGSkH1sdovNfN3dW1hmnaEDwuJKwxGdo=";
+    hash = "sha256-F88okvK9OjnYA9WY09vhnFocKLoLUNZTZI2PfhyD98M=";
   };
 
   strictDeps = true;
