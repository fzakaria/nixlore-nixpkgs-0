From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sil: enable strictDeps
Date: Sun, 01 Nov 2026 18:14:32 +0000
Message-ID: <581868.patch.bd3c87a18dd8@nixpkgs.nixlore.dev>
In-Reply-To: <581868@nixpkgs.nixlore.dev>
References: <581868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581868/commits/bd3c87a18dd8a1e60f375d5fac42e8a59e4a34fb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sil/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/sil/package.nix b/pkgs/by-name/si/sil/package.nix
index eb6d31d18b2c..94025ea419fe 100644
--- a/pkgs/by-name/si/sil/package.nix
+++ b/pkgs/by-name/si/sil/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     libxmu
   ];
 
+  strictDeps = true;
+
   sourceRoot = "${finalAttrs.src.name}/Sil/src";
 
   makefile = "Makefile.std";
