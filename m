From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pango: enable strictDeps
Date: Fri, 20 Nov 2026 13:41:10 +0000
Message-ID: <590864.patch.5bdc96248440@nixpkgs.nixlore.dev>
In-Reply-To: <590864@nixpkgs.nixlore.dev>
References: <590864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590864/commits/5bdc96248440fe770c2321460ee065d783590f7c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pango/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index d6c9ffd942dc..8248ff8a8367 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -75,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     (lib.mesonBool "documentation" withIntrospection)
     (lib.mesonBool "man-pages" true)
