From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/42] alcom: unbreak on darwin
Date: Sat, 31 Oct 2026 23:28:48 +0000
Message-ID: <581583.patch.b00fc5ab0a24@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/b00fc5ab0a245eadf977f3736ffd9b08f79114d3
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alcom/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index 0bba99f70f15..e60ed689377b 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -75,7 +75,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       Scrumplex
       ImSapphire
     ];
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "ALCOM";
   };
 })
