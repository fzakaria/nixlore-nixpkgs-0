From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xss-lock: add maintainer
Date: Thu, 22 Oct 2026 20:01:04 +0000
Message-ID: <577517.patch.c09b2305d4b9@nixpkgs.nixlore.dev>
In-Reply-To: <577517@nixpkgs.nixlore.dev>
References: <577517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577517/commits/c09b2305d4b965f3f33e79742510726c19a6f393
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xss-lock/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index 8b40b1fc105c..1aa5f26c278d 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation {
     mainProgram = "xss-lock";
     maintainers = with lib.maintainers; [
       malyn
+      coolcuber
     ];
     platforms = lib.platforms.linux;
   };
