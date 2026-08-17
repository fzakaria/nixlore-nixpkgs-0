From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-flashback: remove unused argument 'buildEnv'
Date: Mon, 17 Aug 2026 12:19:33 +0000
Message-ID: <553637.patch.f4969b69ac2e@nixpkgs.nixlore.dev>
In-Reply-To: <553637@nixpkgs.nixlore.dev>
References: <553637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553637/commits/f4969b69ac2ef116bc7fe06fbe1d0c32f13a4f8e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-flashback/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-flashback/package.nix b/pkgs/by-name/gn/gnome-flashback/package.nix
index 4681896ebdb3..0e7d8bc5b4d1 100644
--- a/pkgs/by-name/gn/gnome-flashback/package.nix
+++ b/pkgs/by-name/gn/gnome-flashback/package.nix
@@ -32,7 +32,6 @@
   libxxf86vm,
   nixosTests,
   runCommand,
-  buildEnv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
