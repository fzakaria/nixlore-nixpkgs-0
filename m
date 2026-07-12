From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libnfs: `__strucuredAttrs`, `strictDeps`
Date: Sun, 12 Jul 2026 14:17:26 +0000
Message-ID: <541055.patch.dc30f57227ac@nixpkgs.nixlore.dev>
In-Reply-To: <541055@nixpkgs.nixlore.dev>
References: <541055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541055/commits/dc30f57227acda6d7883723bd3ff03dc5f91a87c
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this does not change the output (modulo path)
---
 pkgs/by-name/li/libnfs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libnfs/package.nix b/pkgs/by-name/li/libnfs/package.nix
index 7b18a7384332..2a874dfab438 100644
--- a/pkgs/by-name/li/libnfs/package.nix
+++ b/pkgs/by-name/li/libnfs/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-DENABLE_MULTITHREADING=ON"
   ];
 
+  __structuredAtts = true;
+  strictDeps = true;
   enableParallelBuilding = true;
 
   meta = {
