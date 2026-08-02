From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typstyle: set __structuredAttrs and strictDeps to true
Date: Sun, 02 Aug 2026 06:58:25 +0000
Message-ID: <548342.patch.1f7101551957@nixpkgs.nixlore.dev>
In-Reply-To: <548342@nixpkgs.nixlore.dev>
References: <548342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548342/commits/1f71015519574d3a63e1b5fedbd933f14bd56b3f
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typstyle/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ty/typstyle/package.nix b/pkgs/by-name/ty/typstyle/package.nix
index d38aa6597dfc..12df23410c1f 100644
--- a/pkgs/by-name/ty/typstyle/package.nix
+++ b/pkgs/by-name/ty/typstyle/package.nix
@@ -9,6 +9,8 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typstyle";
   version = "0.15.1";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "typstyle-rs";
