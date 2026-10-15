From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chafa: add libwebp to buildInputs
Date: Thu, 15 Oct 2026 05:57:25 +0000
Message-ID: <574263.patch.8b764df137ad@nixpkgs.nixlore.dev>
In-Reply-To: <574263@nixpkgs.nixlore.dev>
References: <574263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574263/commits/8b764df137ad6d11b75e8359119b6484c1f47ef9
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chafa/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index 8112c3b06529..6b7e869e6c46 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -11,6 +11,7 @@
   libavif,
   libjxl,
   librsvg,
+  libwebp,
   libxslt,
   libxml2,
   docbook_xml_dtd_412,
@@ -57,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libavif
     libjxl
     librsvg
+    libwebp
   ];
 
   patches = [ ./xmlcatalog_patch.patch ];
