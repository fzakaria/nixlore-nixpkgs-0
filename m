From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] ascii: 3.32 -> 3.33
Date: Wed, 04 Nov 2026 10:08:18 +0000
Message-ID: <583126.patch.b58d6d1cb39e@nixpkgs.nixlore.dev>
In-Reply-To: <583126@nixpkgs.nixlore.dev>
References: <583126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583126/commits/b58d6d1cb39e6b714934f015506c15b54483b1bb
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ascii/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/ascii/package.nix b/pkgs/by-name/as/ascii/package.nix
index 66a3bdddbc4b..187c5e2259a4 100644
--- a/pkgs/by-name/as/ascii/package.nix
+++ b/pkgs/by-name/as/ascii/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ascii";
-  version = "3.32";
+  version = "3.33";
 
   src = fetchFromGitLab {
     owner = "esr";
     repo = "ascii";
     tag = finalAttrs.version;
-    hash = "sha256-dqleZdqJIjwUy6Ky0329iLfYSluAgHs68LHgLkQcu5Y=";
+    hash = "sha256-J1ACZejfrFMQGXpnFBu527HXELICETG8d3upLpUhxpg=";
   };
 
   nativeBuildInputs = [
