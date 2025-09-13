From: =?utf-8?q?Adrian_Sad=C5=82ocha?= <adrian@sadlocha.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskwarrior3: add Necior to maintainers
Date: Sat, 13 Sep 2025 20:36:07 +0000
Message-ID: <442733.patch.8c9e93bd5e5c@nixpkgs.nixlore.dev>
In-Reply-To: <442733@nixpkgs.nixlore.dev>
References: <442733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442733/commits/8c9e93bd5e5c8285d92288e8065a93823d763181
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb2b1093afaf3fc6927bb984798daf522a68c804)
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
