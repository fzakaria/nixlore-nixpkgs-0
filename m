From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] glibmm_2_4: enable structuredAttrs and strictDeps
Date: Thu, 03 Sep 2026 23:04:23 +0000
Message-ID: <559692.patch.0b8536ce9260@nixpkgs.nixlore.dev>
In-Reply-To: <559692@nixpkgs.nixlore.dev>
References: <559692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559692/commits/0b8536ce9260b1380b5b08ca3226507bbc05ca91
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glibmm_2_4/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gl/glibmm_2_4/package.nix b/pkgs/by-name/gl/glibmm_2_4/package.nix
index 3a564605f7fa..13cf5e5d141c 100644
--- a/pkgs/by-name/gl/glibmm_2_4/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_4/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "glibmm";
   version = "2.66.8";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "mirror://gnome/sources/glibmm/${lib.versions.majorMinor finalAttrs.version}/glibmm-${finalAttrs.version}.tar.xz";
     hash = "sha256-ZPEdO5WiTiqNQWbs/1GHMPeezCciLvQfr3x+A0D8kyk=";
