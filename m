From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkbprint: 1.0.7 -> 1.0.8
Date: Sat, 25 Jul 2026 09:31:33 +0000
Message-ID: <545548.patch.fcb270ccb90d@nixpkgs.nixlore.dev>
In-Reply-To: <545548@nixpkgs.nixlore.dev>
References: <545548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545548/commits/fcb270ccb90dc5f0415d2a9bf586812ffb2a2358
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xkbprint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xk/xkbprint/package.nix b/pkgs/by-name/xk/xkbprint/package.nix
index 831e8e04306b..d405e56d5cee 100644
--- a/pkgs/by-name/xk/xkbprint/package.nix
+++ b/pkgs/by-name/xk/xkbprint/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xkbprint";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "xkbprint";
     tag = "xkbprint-${finalAttrs.version}";
-    hash = "sha256-JcVXwhEV6tTdgBNki7MuUPjjZOjVE83uBP/yc+ShycE=";
+    hash = "sha256-ul/gMblKljyUYA2EK1X3FRRKbJ6I0x9Y31Bmi4QdDoo=";
   };
 
   strictDeps = true;
