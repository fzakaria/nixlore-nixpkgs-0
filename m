From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] potrace: enable structuredAttrs
Date: Mon, 16 Nov 2026 20:08:30 +0000
Message-ID: <589153.patch.fa791d8358c0@nixpkgs.nixlore.dev>
In-Reply-To: <589153@nixpkgs.nixlore.dev>
References: <589153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589153/commits/fa791d8358c0f2cec59fba1575868cff0a0ae4a3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/potrace/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/potrace/package.nix b/pkgs/by-name/po/potrace/package.nix
index b16b556ebc0e..5e04fec1e7b9 100644
--- a/pkgs/by-name/po/potrace/package.nix
+++ b/pkgs/by-name/po/potrace/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
   doCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://potrace.sourceforge.net/";
     description = "Tool for tracing a bitmap, which means, transforming a bitmap into a smooth, scalable image";
