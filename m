From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chafa: add libwebp to buildInputs
Date: Fri, 16 Oct 2026 05:10:35 +0000
Message-ID: <574703.patch.24273d757e2e@nixpkgs.nixlore.dev>
In-Reply-To: <574703@nixpkgs.nixlore.dev>
References: <574703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574703/commits/24273d757e2ed22809962b49e490a484292ff85d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b764df137ad6d11b75e8359119b6484c1f47ef9)
---
 pkgs/by-name/ch/chafa/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index 2136dbe5c279..c7dc8216eff6 100644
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
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     libavif
     libjxl
     librsvg
+    libwebp
   ];
 
   patches = [ ./xmlcatalog_patch.patch ];
