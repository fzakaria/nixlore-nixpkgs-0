From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmidecode: add mainProgram attribute
Date: Mon, 15 Jun 2026 22:31:44 +0000
Message-ID: <532110.patch.17673bdd52d3@nixpkgs.nixlore.dev>
In-Reply-To: <532110@nixpkgs.nixlore.dev>
References: <532110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532110/commits/17673bdd52d362483908d266038334e8640ef3be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba05b2e628bb964106f277c7c6c65229040aa4f4)
---
 pkgs/by-name/dm/dmidecode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dm/dmidecode/package.nix b/pkgs/by-name/dm/dmidecode/package.nix
index c91077f5fb71..81fae125c9df 100644
--- a/pkgs/by-name/dm/dmidecode/package.nix
+++ b/pkgs/by-name/dm/dmidecode/package.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
+    mainProgram = "dmidecode";
   };
 })
