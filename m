From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpg123: enable structuredAttrs
Date: Thu, 26 Nov 2026 11:26:16 +0000
Message-ID: <593579.patch.18872a3a8d76@nixpkgs.nixlore.dev>
In-Reply-To: <593579@nixpkgs.nixlore.dev>
References: <593579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593579/commits/18872a3a8d766ae61a28734026cc706d6494ecce
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpg123/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mpg123/package.nix b/pkgs/by-name/mp/mpg123/package.nix
index 6bae52ba4e06..9654511ecf76 100644
--- a/pkgs/by-name/mp/mpg123/package.nix
+++ b/pkgs/by-name/mp/mpg123/package.nix
@@ -94,6 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Fast console MPEG Audio Player and decoder library";
     homepage = "https://mpg123.org";
