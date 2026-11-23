From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontforge: enable structuredAttrs
Date: Mon, 23 Nov 2026 11:47:59 +0000
Message-ID: <592087.patch.7d16f17ed186@nixpkgs.nixlore.dev>
In-Reply-To: <592087@nixpkgs.nixlore.dev>
References: <592087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592087/commits/7d16f17ed186440d2b3d46db87431c57e23b0fcc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontforge/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index 8197a82a0c25..027f849ca5d8 100644
--- a/pkgs/by-name/fo/fontforge/package.nix
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -135,6 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
     export SOURCE_DATE_EPOCH=$(date -d ${finalAttrs.version} +%s)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Font editor";
     homepage = "https://fontforge.github.io";
