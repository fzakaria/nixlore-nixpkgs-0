From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/42] conceal: unbreak on darwin
Date: Sat, 31 Oct 2026 23:28:58 +0000
Message-ID: <581583.patch.b58f18703a75@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/b58f18703a752a2cfe373605b8ed921db7334ac8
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
