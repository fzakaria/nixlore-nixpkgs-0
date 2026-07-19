From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfect_dark: fix hash
Date: Sun, 19 Jul 2026 01:41:09 +0000
Message-ID: <543386.patch.6e2c517f77e6@nixpkgs.nixlore.dev>
In-Reply-To: <543386@nixpkgs.nixlore.dev>
References: <543386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543386/commits/6e2c517f77e6f993eed77d2753eb7a993f3465f4
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfect_dark/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index 6b19faed103d..9988fc6b9a11 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "perfect-dark-pc-port";
     repo = "perfect_dark";
     rev = "514bf7affd3259b7919165201342ff81a026d92c";
-    hash = "sha256-J0n3hBxNZeLaFcR6NMIHO9QWEpKje5aORZOwn4vJG6M=";
+    hash = "sha256-HjkVk7AJFTpWE2RqQTwEp6vUzocIjMp7xs8c6Az7CBo=";
 
     postFetch = ''
       pushd $out
