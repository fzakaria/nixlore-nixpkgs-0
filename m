From: =?utf-8?q?Adrian_Sad=C5=82ocha?= <adrian@sadlocha.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskwarrior3: add Necior to maintainers
Date: Fri, 12 Sep 2025 19:31:00 +0000
Message-ID: <442455.patch.fb2b1093afaf@nixpkgs.nixlore.dev>
In-Reply-To: <442455@nixpkgs.nixlore.dev>
References: <442455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442455/commits/fb2b1093afaf3fc6927bb984798daf522a68c804
X-GitHub-Login: Necior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskwarrior3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 0224cbe2d8aa..3f100fbb6b7c 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -122,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
       oxalica
       mlaradji
       doronbehar
+      Necior
     ];
     mainProgram = "task";
     platforms = lib.platforms.unix;
