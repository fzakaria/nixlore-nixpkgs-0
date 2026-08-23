From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libzippp: set strictDeps and __structuredAttrs
Date: Sun, 23 Aug 2026 22:33:01 +0000
Message-ID: <555878.patch.7ea49f1077dc@nixpkgs.nixlore.dev>
In-Reply-To: <555878@nixpkgs.nixlore.dev>
References: <555878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555878/commits/7ea49f1077dcf450c6d1656f4c328ecb86921236
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzippp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libzippp/package.nix b/pkgs/by-name/li/libzippp/package.nix
index b5b8e5328153..349bccb680d4 100644
--- a/pkgs/by-name/li/libzippp/package.nix
+++ b/pkgs/by-name/li/libzippp/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DLIBZIPPP_GNUINSTALLDIRS=ON"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     libzip
