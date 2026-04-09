From: "Camilo Vera" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] curl: add caverav to maintainers
Date: Thu, 09 Apr 2026 16:43:42 +0000
Message-ID: <508360.patch.674b568d3012@nixpkgs.nixlore.dev>
In-Reply-To: <508360@nixpkgs.nixlore.dev>
References: <508360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508360/commits/674b568d3012cbc3f9100e21b3e7797f7fb41c58
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlMinimal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 1d1c9c0fe0c2..8ffa59f831f9 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -284,6 +284,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.curl;
     maintainers = with lib.maintainers; [
       Scrumplex
+      caverav
     ];
     teams = [ lib.teams.security-review ];
     platforms = lib.platforms.all;
