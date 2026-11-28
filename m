From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] netease-cloud-music: fix package checks
Date: Sat, 28 Nov 2026 02:06:34 +0000
Message-ID: <594425.patch.7617e65661b4@nixpkgs.nixlore.dev>
In-Reply-To: <594425@nixpkgs.nixlore.dev>
References: <594425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594425/commits/7617e65661b45591b3989f4c8b43ddfcd3001e2b
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-sol)
---
 pkgs/by-name/ne/netease-cloud-music/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netease-cloud-music/package.nix b/pkgs/by-name/ne/netease-cloud-music/package.nix
index 6d6626b6d351..c32284b79199 100644
--- a/pkgs/by-name/ne/netease-cloud-music/package.nix
+++ b/pkgs/by-name/ne/netease-cloud-music/package.nix
@@ -22,6 +22,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   dontUnpack = true;
   dontStrip = true;
+  strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [ _7zz ];
 
