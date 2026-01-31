From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tytanic: add tingerrr to maintainers
Date: Sat, 31 Jan 2026 17:09:48 +0000
Message-ID: <485667.patch.9aa5e2697b26@nixpkgs.nixlore.dev>
In-Reply-To: <485667@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667/commits/9aa5e2697b264cee22a13759f85754c99d5a7c24
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/tytanic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ty/tytanic/package.nix b/pkgs/by-name/ty/tytanic/package.nix
index c2a485a83580..918e5bf3d870 100644
--- a/pkgs/by-name/ty/tytanic/package.nix
+++ b/pkgs/by-name/ty/tytanic/package.nix
@@ -84,6 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       andrew15-5
       apcamargo
+      tingerrr
     ];
   };
 })
