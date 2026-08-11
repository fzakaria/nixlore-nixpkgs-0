From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] monodraw: add `__structuredAtttrs` and `strictDeps` attributes
Date: Tue, 11 Aug 2026 15:03:50 +0000
Message-ID: <551522.patch.3997b2ad7184@nixpkgs.nixlore.dev>
In-Reply-To: <551522@nixpkgs.nixlore.dev>
References: <551522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551522/commits/3997b2ad7184bc63afffbb56a91268c6723af17e
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monodraw/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mo/monodraw/package.nix b/pkgs/by-name/mo/monodraw/package.nix
index 386fe0127ef7..94e8ca34a053 100644
--- a/pkgs/by-name/mo/monodraw/package.nix
+++ b/pkgs/by-name/mo/monodraw/package.nix
@@ -19,6 +19,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "monodraw";
   version = "1.7.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "https://updates.helftone.com/monodraw/downloads/Monodraw-b${build}.zip";
     hash = "sha256-7ti/FXoxNMhSYV7TWTeP8mAnCdqukI0SgDdW6RRQsFc=";
