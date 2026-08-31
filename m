From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jbig2dec: enable structuredAttrs
Date: Mon, 31 Aug 2026 09:45:13 +0000
Message-ID: <558323.patch.dceabcb721ce@nixpkgs.nixlore.dev>
In-Reply-To: <558323@nixpkgs.nixlore.dev>
References: <558323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558323/commits/dceabcb721ce1b0c3b97507f2df33a3fda049ab5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbig2dec/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jb/jbig2dec/package.nix b/pkgs/by-name/jb/jbig2dec/package.nix
index 557c9885484e..097483c1bb7f 100644
--- a/pkgs/by-name/jb/jbig2dec/package.nix
+++ b/pkgs/by-name/jb/jbig2dec/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [ python3 ];
   doCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.jbig2dec.com/";
     description = "Decoder implementation of the JBIG2 image compression format";
