From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphviz: enable structuredAttrs
Date: Mon, 31 Aug 2026 09:58:10 +0000
Message-ID: <558330.patch.198e13c4e53f@nixpkgs.nixlore.dev>
In-Reply-To: <558330@nixpkgs.nixlore.dev>
References: <558330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558330/commits/198e13c4e53f602931e5dedf2d3f90b57227fc6d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphviz/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/graphviz/package.nix b/pkgs/by-name/gr/graphviz/package.nix
index 1a0439dbe8cc..9af4534b9e97 100644
--- a/pkgs/by-name/gr/graphviz/package.nix
+++ b/pkgs/by-name/gr/graphviz/package.nix
@@ -136,6 +136,8 @@ stdenv.mkDerivation (finalAttrs: {
         '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://graphviz.org";
     changelog = "https://gitlab.com/graphviz/graphviz/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
