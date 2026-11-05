From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amf-headers: enable strictDeps, enable structuredAttrs
Date: Thu, 05 Nov 2026 09:47:10 +0000
Message-ID: <583542.patch.5ea172214e48@nixpkgs.nixlore.dev>
In-Reply-To: <583542@nixpkgs.nixlore.dev>
References: <583542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583542/commits/5ea172214e484cd2dba3b6b5ca6b3c35a672605c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amf-headers/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/am/amf-headers/package.nix b/pkgs/by-name/am/amf-headers/package.nix
index ae5184717898..50f4698abd2c 100644
--- a/pkgs/by-name/am/amf-headers/package.nix
+++ b/pkgs/by-name/am/amf-headers/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r amf/public/include/* $out/include/AMF
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Headers for The Advanced Media Framework (AMF)";
     homepage = "https://github.com/GPUOpen-LibrariesAndSDKs/AMF";
