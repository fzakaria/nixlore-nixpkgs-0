From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] hdf5_1_14: add strictDeps, __structuredAttrs
Date: Sat, 07 Nov 2026 00:43:50 +0000
Message-ID: <584219.patch.693cd8c1f28e@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219/commits/693cd8c1f28e61f0de5ca67aa14a3d0bfe9479c7
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_1_14/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hd/hdf5_1_14/package.nix b/pkgs/by-name/hd/hdf5_1_14/package.nix
index 22dc996efda1..6839b5a1cd8c 100644
--- a/pkgs/by-name/hd/hdf5_1_14/package.nix
+++ b/pkgs/by-name/hd/hdf5_1_14/package.nix
@@ -52,6 +52,9 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru = {
     inherit
       cppSupport
