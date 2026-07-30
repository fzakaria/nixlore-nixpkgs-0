From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lsof: strictDeps, __structuredAttrs
Date: Thu, 30 Jul 2026 23:36:30 +0000
Message-ID: <547587.patch.ba99e636635c@nixpkgs.nixlore.dev>
In-Reply-To: <547587@nixpkgs.nixlore.dev>
References: <547587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547587/commits/ba99e636635c2e5f28bea71d063f027431c44a58
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not change the output (modulo path)
---
 pkgs/by-name/ls/lsof/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
index 3d7d8ed4cc96..66e9944c3b2c 100644
--- a/pkgs/by-name/ls/lsof/package.nix
+++ b/pkgs/by-name/ls/lsof/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-o95osjMQvpOVx2b0lCXVp61x2GHQV+HW1iaamVhevng=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
   enableParallelBuilding = true;
 
   postPatch = ''
