From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mesa_glu: enable structuredAttrs
Date: Wed, 21 Oct 2026 22:01:59 +0000
Message-ID: <577049.patch.a80981f1e0bb@nixpkgs.nixlore.dev>
In-Reply-To: <577049@nixpkgs.nixlore.dev>
References: <577049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577049/commits/a80981f1e0bb654f8b92e850bb2b8818d7a37e29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mesa_glu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/mesa_glu/package.nix b/pkgs/by-name/me/mesa_glu/package.nix
index e7d7f82b1ac5..792c7733acd9 100644
--- a/pkgs/by-name/me/mesa_glu/package.nix
+++ b/pkgs/by-name/me/mesa_glu/package.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OpenGL utility library";
     homepage = "https://cgit.freedesktop.org/mesa/glu/";
