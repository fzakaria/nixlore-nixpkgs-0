From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pangomm_1_4: enable structuredAttrs and strictDeps
Date: Sat, 05 Sep 2026 07:14:16 +0000
Message-ID: <560130.patch.214acd3d487f@nixpkgs.nixlore.dev>
In-Reply-To: <560130@nixpkgs.nixlore.dev>
References: <560130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560130/commits/214acd3d487f70a9d840bb3fc3f65fc84330b657
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangomm_2_48/1.4.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/pangomm_2_48/1.4.nix b/pkgs/by-name/pa/pangomm_2_48/1.4.nix
index f55035b0310c..650e26b4a1cb 100644
--- a/pkgs/by-name/pa/pangomm_2_48/1.4.nix
+++ b/pkgs/by-name/pa/pangomm_2_48/1.4.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation rec {
   pname = "pangomm";
   version = "2.46.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
     sha256 = "sha256-uSAWZhUmQk3kuTd/FRL1l4H0H7FsnAJn1hM7oc1o2yI=";
