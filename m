From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] conceal: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:30 +0000
Message-ID: <581956.patch.772b2789942c@nixpkgs.nixlore.dev>
In-Reply-To: <581956@nixpkgs.nixlore.dev>
References: <581956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581956/commits/772b2789942c35d7365d4776632eddb452bfd145
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conceal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/conceal/package.nix b/pkgs/by-name/co/conceal/package.nix
index 1a069abf399d..20b878a92a2d 100644
--- a/pkgs/by-name/co/conceal/package.nix
+++ b/pkgs/by-name/co/conceal/package.nix
@@ -48,6 +48,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
       jedsek
       kashw2
     ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
