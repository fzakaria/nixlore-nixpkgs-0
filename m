From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss_4: 4.3.3 -> 4.3.4
Date: Fri, 06 Nov 2026 13:44:48 +0000
Message-ID: <584019.patch.b6563ed14c68@nixpkgs.nixlore.dev>
In-Reply-To: <584019@nixpkgs.nixlore.dev>
References: <584019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584019/commits/b6563ed14c68098591190559a5b586941df1d66e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index 7dd83e10ac67..2c92f9dc1df1 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -7,7 +7,7 @@
   makeWrapper,
 }:
 let
-  version = "4.3.3";
+  version = "4.3.4";
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "tailwindcss has not been packaged for ${system} yet.";
 
@@ -21,9 +21,9 @@ let
 
   hash =
     {
-      aarch64-darwin = "sha256-zfZGcCmHp0NGTf9NnGD9RIDRwec92Bmppn8QeIFdzp0=";
-      aarch64-linux = "sha256-Vf0LJBIU7/PeHo7k8ieWZi8tLnpJvPynR3z9C6w5gZU=";
-      x86_64-linux = "sha256-3GGzrGuMnKh0wMxMV7JAl5GmTFVAQEyl9TZzYLq8MTo=";
+      aarch64-darwin = "sha256-pRahG0Ob+7Xs1KLRO3XmzcwoTccQrthzHjHS5cA4laQ=";
+      aarch64-linux = "sha256-9te6rh01DtOi3v6Y0LXMWON0AMAXOy441C9pDMxLv+E=";
+      x86_64-linux = "sha256-FJqOzluFVYepwQ3m2p3Lz60OR8TtXcohn3IbPq452Bc=";
     }
     .${system} or throwSystem;
 in
