From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss_4: 4.3.4 -> 4.3.5
Date: Wed, 18 Nov 2026 14:54:07 +0000
Message-ID: <589943.patch.c7f5fa706d01@nixpkgs.nixlore.dev>
In-Reply-To: <589943@nixpkgs.nixlore.dev>
References: <589943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589943/commits/c7f5fa706d01caa5da20d86ef4aa07c076743b6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index 2c92f9dc1df1..e219e74e6c5c 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -7,7 +7,7 @@
   makeWrapper,
 }:
 let
-  version = "4.3.4";
+  version = "4.3.5";
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "tailwindcss has not been packaged for ${system} yet.";
 
@@ -21,9 +21,9 @@ let
 
   hash =
     {
-      aarch64-darwin = "sha256-pRahG0Ob+7Xs1KLRO3XmzcwoTccQrthzHjHS5cA4laQ=";
-      aarch64-linux = "sha256-9te6rh01DtOi3v6Y0LXMWON0AMAXOy441C9pDMxLv+E=";
-      x86_64-linux = "sha256-FJqOzluFVYepwQ3m2p3Lz60OR8TtXcohn3IbPq452Bc=";
+      aarch64-darwin = "sha256-8/T10XJ+K2k7jxyaFJK13YcAjIbqKGvuFYnLRY5iNfw=";
+      aarch64-linux = "sha256-/80NIdvXxgXcEnQ/8MC0fevJY8hrOZZ0CEwcjyyW7K0=";
+      x86_64-linux = "sha256-5HaVzuPw2QYjqR85ObCL3uYQ61rZk0Ct/51BRbKE1sw=";
     }
     .${system} or throwSystem;
 in
