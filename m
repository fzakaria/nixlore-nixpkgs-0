From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jbig2dec: enable strictDeps
Date: Mon, 31 Aug 2026 09:45:12 +0000
Message-ID: <558323.patch.7e51d02b33ca@nixpkgs.nixlore.dev>
In-Reply-To: <558323@nixpkgs.nixlore.dev>
References: <558323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558323/commits/7e51d02b33ca751c1bd18211e7664745bca75f11
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbig2dec/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jb/jbig2dec/package.nix b/pkgs/by-name/jb/jbig2dec/package.nix
index 7ccc8cc7f9b3..557c9885484e 100644
--- a/pkgs/by-name/jb/jbig2dec/package.nix
+++ b/pkgs/by-name/jb/jbig2dec/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
   ];
 
+  strictDeps = true;
+
   # `autogen.sh` runs `configure`, and expects that any flags needed
   # by `configure` (like `--host`) are passed to `autogen.sh`.
   configureScript = "./autogen.sh";
