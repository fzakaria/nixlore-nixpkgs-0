From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steelix: 0-unstable-2026-09-26 -> 0-unstable-2026-09-30
Date: Thu, 08 Oct 2026 19:42:31 +0000
Message-ID: <571837.patch.d95c11959bbd@nixpkgs.nixlore.dev>
In-Reply-To: <571837@nixpkgs.nixlore.dev>
References: <571837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571837/commits/d95c11959bbd2560225a5a512e7e4d8a8f473a30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 8493a02bfd95..024631aab9a8 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -35,13 +35,13 @@ let
   steelix-unwrapped = helix-unwrapped.overrideAttrs (
     finalAttrs: _: {
       pname = "steelix-unwrapped";
-      version = "0-unstable-2026-09-26";
+      version = "0-unstable-2026-09-30";
 
       src = fetchFromGitHub {
         owner = "mattwparas";
         repo = "helix";
-        rev = "df595c7dc5729e2712c79dd2e35977e3474b3ec6";
-        hash = "sha256-zWOzgArhg4PCgi8AMKLtcttBtchlQJay6atEpobCASk=";
+        rev = "ee451df4ff6b0f6416a128f26affc2052b0669c6";
+        hash = "sha256-pPQFqMoUvDFsCDBjEWzrxb6x+5YXY/ELD5CTl/Tf5N8=";
       };
 
       cargoDeps = rustPlatform.fetchCargoVendor {
