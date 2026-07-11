From: "gale" <git@galewebsite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] slimevr-server: mark brokwn on darwin
Date: Sat, 11 Jul 2026 23:20:28 +0000
Message-ID: <540896.patch.f74443a0c214@nixpkgs.nixlore.dev>
In-Reply-To: <540896@nixpkgs.nixlore.dev>
References: <540896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540896/commits/f74443a0c214fccfffeb01f2c6c6972eafd97dac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

slimevr already was.

(cherry picked from commit d1090e782ef3ecbc61ff84cab7e9671f7bf5bb57)
---
 pkgs/by-name/sl/slimevr-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sl/slimevr-server/package.nix b/pkgs/by-name/sl/slimevr-server/package.nix
index 55e3846a4855..97f009fbca92 100644
--- a/pkgs/by-name/sl/slimevr-server/package.nix
+++ b/pkgs/by-name/sl/slimevr-server/package.nix
@@ -99,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
       loucass003
     ];
     platforms = with lib.platforms; darwin ++ linux;
+    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "slimevr-server";
   };
 })
