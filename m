From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renpyMinimal: 8.5.2.26010301-unstable-2026-03-27 -> 8.5.2.26010301
Date: Sat, 09 May 2026 09:44:24 +0000
Message-ID: <518338.patch.c212b9ba5be7@nixpkgs.nixlore.dev>
In-Reply-To: <518338@nixpkgs.nixlore.dev>
References: <518338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518338/commits/c212b9ba5be7f40eec6bf235bf09e68df452c83f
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
