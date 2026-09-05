From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libsigcxx_2_0: enable structuredAttrs and strictDeps
Date: Sat, 05 Sep 2026 06:20:47 +0000
Message-ID: <560126.patch.07387e61cb97@nixpkgs.nixlore.dev>
In-Reply-To: <560126@nixpkgs.nixlore.dev>
References: <560126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560126/commits/07387e61cb97c937899c8f9d0b75fdfad13c9b52
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsigcxx/2.0.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libsigcxx/2.0.nix b/pkgs/development/libraries/libsigcxx/2.0.nix
index 0d72ebe9958e..260e21855ee3 100644
--- a/pkgs/development/libraries/libsigcxx/2.0.nix
+++ b/pkgs/development/libraries/libsigcxx/2.0.nix
@@ -12,6 +12,9 @@ stdenv.mkDerivation rec {
   pname = "libsigc++";
   version = "2.12.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "mirror://gnome/sources/libsigc++/${lib.versions.majorMinor version}/libsigc++-${version}.tar.xz";
     sha256 = "sha256-qdvuMjNR0Qm3ruB0qcuJyj57z4rY7e8YUfTPNZvVCEM=";
