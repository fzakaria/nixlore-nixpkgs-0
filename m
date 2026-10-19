From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steelix: 0-unstable-2026-09-30 -> 0-unstable-2026-10-18
Date: Mon, 19 Oct 2026 16:06:14 +0000
Message-ID: <576035.patch.6b3af99adebe@nixpkgs.nixlore.dev>
In-Reply-To: <576035@nixpkgs.nixlore.dev>
References: <576035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576035/commits/6b3af99adebeee7a53580ba1286efbae820c7815
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 024631aab9a8..a2080d4d2b56 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -35,13 +35,13 @@ let
   steelix-unwrapped = helix-unwrapped.overrideAttrs (
     finalAttrs: _: {
       pname = "steelix-unwrapped";
-      version = "0-unstable-2026-09-30";
+      version = "0-unstable-2026-10-18";
 
       src = fetchFromGitHub {
         owner = "mattwparas";
         repo = "helix";
-        rev = "ee451df4ff6b0f6416a128f26affc2052b0669c6";
-        hash = "sha256-pPQFqMoUvDFsCDBjEWzrxb6x+5YXY/ELD5CTl/Tf5N8=";
+        rev = "16a26934f39152b5cd81bf2f6944e18e680314d0";
+        hash = "sha256-FU4WIMHhIyvEMxHeN8+Qgb3VHsU6DP74ylsyZACLzM8=";
       };
 
       cargoDeps = rustPlatform.fetchCargoVendor {
