From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] imagineer: drop obsolete `broken`
Date: Sun, 12 Jul 2026 22:01:58 +0000
Message-ID: <541220.patch.bfee621d4a0a@nixpkgs.nixlore.dev>
In-Reply-To: <541220@nixpkgs.nixlore.dev>
References: <541220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541220/commits/bfee621d4a0a2ba7549918de8ff7e8c1b1c8f14c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imagineer/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/im/imagineer/package.nix b/pkgs/by-name/im/imagineer/package.nix
index 24e108b02ff0..3114786491e2 100644
--- a/pkgs/by-name/im/imagineer/package.nix
+++ b/pkgs/by-name/im/imagineer/package.nix
@@ -51,7 +51,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
     mainProgram = "ig";
-    # The last successful Darwin Hydra build was in 2024
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 })
