From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] adapta-gtk-theme: enable `__structuredAttrs` and `strictDeps`
Date: Sun, 02 Aug 2026 22:00:27 +0000
Message-ID: <548594.patch.7af5d3cd11c0@nixpkgs.nixlore.dev>
In-Reply-To: <548594@nixpkgs.nixlore.dev>
References: <548594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548594/commits/7af5d3cd11c0af97e8b8af2bcbaec524dc22f770
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adapta-gtk-theme/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
index deddea76d137..090e15a94b74 100644
--- a/pkgs/by-name/ad/adapta-gtk-theme/package.nix
+++ b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "19skrhp10xx07hbd0lr3d619vj2im35d8p9rmb4v4zacci804q04";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   patches = [
     ./disable-gtk2.patch
   ];
