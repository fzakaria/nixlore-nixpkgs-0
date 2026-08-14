From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jemalloc: enable structuredAttrs
Date: Fri, 14 Aug 2026 15:49:15 +0000
Message-ID: <552698.patch.3dda88ce7731@nixpkgs.nixlore.dev>
In-Reply-To: <552698@nixpkgs.nixlore.dev>
References: <552698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552698/commits/3dda88ce7731815fb58a8617a5a5f2b56af3bc0a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jemalloc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
index 0669c9716c22..4c353c3617aa 100644
--- a/pkgs/by-name/je/jemalloc/package.nix
+++ b/pkgs/by-name/je/jemalloc/package.nix
@@ -115,6 +115,8 @@ stdenv.mkDerivation (finalAttrs: {
   # Parallel builds break reproducibility.
   enableParallelBuilding = false;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://jemalloc.net/";
     downloadPage = "https://github.com/jemalloc/jemalloc";
