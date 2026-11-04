From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] golazo: Enable strictDeps
Date: Wed, 04 Nov 2026 01:09:45 +0000
Message-ID: <582941.patch.d0df278ade50@nixpkgs.nixlore.dev>
In-Reply-To: <582941@nixpkgs.nixlore.dev>
References: <582941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582941/commits/d0df278ade503666be8b2e38b1ed7c6d59c2ea10
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 03a6e4d69064bc245e6fdf2ddf3e46abaf82da21)
---
 pkgs/by-name/go/golazo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
index b53de0b6af67..eb377e1ec97e 100644
--- a/pkgs/by-name/go/golazo/package.nix
+++ b/pkgs/by-name/go/golazo/package.nix
@@ -28,6 +28,7 @@ buildGoModule (finalAttrs: {
   ];
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
