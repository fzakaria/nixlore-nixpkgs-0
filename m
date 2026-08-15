From: =?utf-8?q?Laurent_Sava=C3=ABte?= <laurent@where.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.59.2 -> 0.63.5
Date: Sat, 15 Aug 2026 15:01:31 +0000
Message-ID: <553004.patch.f86b4536bfc4@nixpkgs.nixlore.dev>
In-Reply-To: <553004@nixpkgs.nixlore.dev>
References: <553004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553004/commits/f86b4536bfc4a29d57430d540548993a7216d1e8
X-GitHub-Login: laurentS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metabase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metabase/package.nix b/pkgs/by-name/me/metabase/package.nix
index 3a74f532df49..275083d38ed5 100644
--- a/pkgs/by-name/me/metabase/package.nix
+++ b/pkgs/by-name/me/metabase/package.nix
@@ -12,11 +12,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metabase";
-  version = "0.59.2";
+  version = "0.63.5";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${finalAttrs.version}/metabase.jar";
-    hash = "sha256-k1UfpSHOBsFZF85q0LhuiC9L5R8fbSnZBRB5MjBUh+M=";
+    hash = "sha256-dr9ezSvYgweyViXYAmf8VYN15mdWqcQ9EsdSIxHUrLQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
