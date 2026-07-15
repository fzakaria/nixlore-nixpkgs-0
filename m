From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngtcp2: 1.23.0 -> 1.26.0
Date: Wed, 15 Jul 2026 04:27:43 +0000
Message-ID: <542068.patch.4153a052fd10@nixpkgs.nixlore.dev>
In-Reply-To: <542068@nixpkgs.nixlore.dev>
References: <542068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542068/commits/4153a052fd107c10aff8b501e89150598585716c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngtcp2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngtcp2/package.nix b/pkgs/by-name/ng/ngtcp2/package.nix
index 20dac13831d2..a8096bc0e88b 100644
--- a/pkgs/by-name/ng/ngtcp2/package.nix
+++ b/pkgs/by-name/ng/ngtcp2/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ngtcp2";
-  version = "1.23.0";
+  version = "1.26.0";
 
   src = fetchurl {
     url = "https://github.com/ngtcp2/ngtcp2/releases/download/v${finalAttrs.version}/ngtcp2-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-3kuZ/8kNm5V0TESg2rYcnyqYSLiBuP3rl0rrXqEIAso=";
+    hash = "sha256-991AnizQ8a9Lx5C+Xjf2BsDoa19pkp0S4hUiCuFPINk=";
   };
 
   outputs = [
