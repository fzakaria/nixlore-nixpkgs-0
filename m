From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iagno: enable structuredAttrs and strictDeps
Date: Thu, 27 Aug 2026 16:38:05 +0000
Message-ID: <557101.patch.bdd43d1b0e82@nixpkgs.nixlore.dev>
In-Reply-To: <557101@nixpkgs.nixlore.dev>
References: <557101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557101/commits/bdd43d1b0e82258cc4e8b2af58818034889bf548
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iagno/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ia/iagno/package.nix b/pkgs/by-name/ia/iagno/package.nix
index 03b669d73af8..5d42e02585e9 100644
--- a/pkgs/by-name/ia/iagno/package.nix
+++ b/pkgs/by-name/ia/iagno/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "iagno";
   version = "50.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "mirror://gnome/sources/iagno/${lib.versions.major finalAttrs.version}/iagno-${finalAttrs.version}.tar.xz";
     hash = "sha256-/f1i0YdEGuofHWoOy71OJ3B/XI3cB5cUHKdQ3TBdyII=";
