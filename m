From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php83: 8.3.33 -> 8.3.35
Date: Sun, 27 Sep 2026 09:54:52 +0000
Message-ID: <567415.patch.e6ce58c1d2d6@nixpkgs.nixlore.dev>
In-Reply-To: <567415@nixpkgs.nixlore.dev>
References: <567415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567415/commits/e6ce58c1d2d67e4d947b38978f7f6f9b724b31b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71445f2a5cfff53f5be6b39cd8401462fa3d6756)
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index e30d548bc606..7e50947001fa 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -73,8 +73,8 @@ in
     hash = "sha256-U2Lyp6DnFoznIv6gBIsaHSjg98wmXEF99nDGVnBpUBg=";
   };
   php83 = mkPhp {
-    version = "8.3.33";
-    hash = "sha256-+cn00M12ksbj2jY81MpyqCakmuGPXtQwtvyue8KIHhg=";
+    version = "8.3.35";
+    hash = "sha256-4nnZ7JDZvKuQDRRoFuWxHT6JJLgOK6NsfX2ufXHcvy0=";
   };
   php84 = mkPhp {
     version = "8.4.25";
