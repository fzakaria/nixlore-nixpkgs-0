From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] rsop: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:35 +0000
Message-ID: <581956.patch.8ac495fafb1c@nixpkgs.nixlore.dev>
In-Reply-To: <581956@nixpkgs.nixlore.dev>
References: <581956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581956/commits/8ac495fafb1ca7e9f6e23c4669691f04af492ddf
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsop/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/rs/rsop/package.nix b/pkgs/by-name/rs/rsop/package.nix
index a2f582dd5a6b..98afcc4a805f 100644
--- a/pkgs/by-name/rs/rsop/package.nix
+++ b/pkgs/by-name/rs/rsop/package.nix
@@ -45,7 +45,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ nikstur ];
     mainProgram = "rsop";
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
