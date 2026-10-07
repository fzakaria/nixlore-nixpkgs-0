From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stremio-linux-shell: remove redundant `strictDeps = true`
Date: Wed, 07 Oct 2026 20:38:10 +0000
Message-ID: <571492.patch.4a2fdcd43310@nixpkgs.nixlore.dev>
In-Reply-To: <571492@nixpkgs.nixlore.dev>
References: <571492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571492/commits/4a2fdcd43310443ee389901dd98346b7a2bc6853
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already set by `buildRustPackage`.
---
 pkgs/by-name/st/stremio-linux-shell/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index 19ef84f82d6d..de53f2ec0bb6 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stremio-linux-shell";
   version = "1.2.2";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
