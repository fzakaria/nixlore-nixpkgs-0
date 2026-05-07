From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renpy: 8.5.2.26010301-unstable-2026-03-27 -> 8.5.2.26010301
Date: Thu, 07 May 2026 11:58:21 +0000
Message-ID: <517648.patch.9551c20e0a37@nixpkgs.nixlore.dev>
In-Reply-To: <517648@nixpkgs.nixlore.dev>
References: <517648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517648/commits/9551c20e0a37da0619a092d63026b40c6e9c342e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renpy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index 0d462441f26f..091b0f8251cb 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -86,7 +86,7 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renpy";
   # unstable version drops dependency on insecure package ecdsa
-  version = "8.5.2.26010301-unstable-2026-03-27";
+  version = "8.5.2.26010301";
 
   src = fetchFromGitHub {
     owner = "renpy";
