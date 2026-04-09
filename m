From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] _6tunnel: modernize fetchFromGitHub usage
Date: Thu, 09 Apr 2026 16:40:07 +0000
Message-ID: <508358.patch.32bdaf12a9f0@nixpkgs.nixlore.dev>
In-Reply-To: <508358@nixpkgs.nixlore.dev>
References: <508358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508358/commits/32bdaf12a9f02b3a9e605f93799d1b1adaf5522b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_6/_6tunnel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/_6/_6tunnel/package.nix b/pkgs/by-name/_6/_6tunnel/package.nix
index f1292c4837da..f6b6f9ef0e43 100644
--- a/pkgs/by-name/_6/_6tunnel/package.nix
+++ b/pkgs/by-name/_6/_6tunnel/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "wojtekka";
     repo = "6tunnel";
     tag = finalAttrs.version;
-    sha256 = "sha256-ftTAFjHlXRrXH6co8bX0RY092lAmv15svZn4BKGVuq0=";
+    hash = "sha256-ftTAFjHlXRrXH6co8bX0RY092lAmv15svZn4BKGVuq0=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
