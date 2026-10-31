From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/42] gittyup: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:16 +0000
Message-ID: <581583.patch.ed2774a90ec0@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/ed2774a90ec07ecd0d3c313751da0d029f75f85d
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gittyup/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gittyup/package.nix b/pkgs/by-name/gi/gittyup/package.nix
index cc83cfa7fe7a..b29a30e40e2f 100644
--- a/pkgs/by-name/gi/gittyup/package.nix
+++ b/pkgs/by-name/gi/gittyup/package.nix
@@ -76,6 +76,5 @@ stdenv.mkDerivation (finalAttrs: {
       phijor
     ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
