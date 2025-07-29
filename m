From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] git: add me-and as maintainer
Date: Tue, 29 Jul 2025 06:03:56 +0000
Message-ID: <429274.patch.1fac62ee8463@nixpkgs.nixlore.dev>
In-Reply-To: <429274@nixpkgs.nixlore.dev>
References: <429274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429274/commits/1fac62ee84631e4225c65a7b8854c3d47d055d2a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa8a4789839b5379063bc484b39eed58984fd5b0)
---
 pkgs/applications/version-management/git/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index b1e74aa96b58..594ea934debc 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -573,6 +573,7 @@ stdenv.mkDerivation (finalAttrs: {
       wmertens
       globin
       kashw2
+      me-and
     ];
     mainProgram = "git";
   };
