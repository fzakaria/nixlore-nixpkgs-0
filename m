From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixpkgs/ocrfeeder: add newline for readability
Date: Fri, 16 Jan 2026 18:36:12 +0000
Message-ID: <480779.patch.2c41b2a180a1@nixpkgs.nixlore.dev>
In-Reply-To: <480779@nixpkgs.nixlore.dev>
References: <480779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480779/commits/2c41b2a180a1badae7e6641ba96232aeea2f4307
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrfeeder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oc/ocrfeeder/package.nix b/pkgs/by-name/oc/ocrfeeder/package.nix
index 3554e3867424..df1bcfc9e45e 100644
--- a/pkgs/by-name/oc/ocrfeeder/package.nix
+++ b/pkgs/by-name/oc/ocrfeeder/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     ))
   ];
+
   patches = [
     # Compiles, but doesn't launch without this, see:
     # https://gitlab.gnome.org/GNOME/ocrfeeder/-/issues/83
