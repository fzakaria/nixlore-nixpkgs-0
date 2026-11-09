From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quakespasm: 0.96.3 -> 0.97.0
Date: Mon, 09 Nov 2026 11:46:09 +0000
Message-ID: <585407.patch.2cd527976848@nixpkgs.nixlore.dev>
In-Reply-To: <585407@nixpkgs.nixlore.dev>
References: <585407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585407/commits/2cd527976848f04657f9822d06ddf43d3511547b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quakespasm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quakespasm/package.nix b/pkgs/by-name/qu/quakespasm/package.nix
index 81251881f2ed..63fa1e9e8b93 100644
--- a/pkgs/by-name/qu/quakespasm/package.nix
+++ b/pkgs/by-name/qu/quakespasm/package.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quakespasm";
-  version = "0.96.3";
+  version = "0.97.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/quakespasm/quakespasm-${finalAttrs.version}.tar.gz";
-    hash = "sha256-tXjWzkpPf04mokRY8YxLzI04VK5iUuuZgu6B2V5QGA4=";
+    hash = "sha256-nhs4uRypizaVERQ2Egnc/eqE3JyOX5c3ET0z/m9/woQ=";
   };
 
   sourceRoot = "quakespasm-${finalAttrs.version}/Quake";
