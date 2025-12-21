From: "Jasi" <jawsi@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] muvm: remove sommelier option entirely
Date: Sun, 21 Dec 2025 01:56:04 +0000
Message-ID: <472855.patch.4067b99a991c@nixpkgs.nixlore.dev>
In-Reply-To: <472855@nixpkgs.nixlore.dev>
References: <472855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472855/commits/4067b99a991ceecd790ae2641182f115f0265168
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DRM native context for asahi has been merged into virglrenderer 1.2.0,
so keeping sommelier is no longer useful.
---
 pkgs/by-name/mu/muvm/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
index d4e277033e87..44a8fb3e3c37 100644
--- a/pkgs/by-name/mu/muvm/package.nix
+++ b/pkgs/by-name/mu/muvm/package.nix
@@ -14,10 +14,6 @@
   coreutils,
   makeBinaryWrapper,
   nix-update-script,
-# TODO: Enable again when sommelier is not broken.
-# For now, don't give false impression of sommelier being supported.
-# sommelier,
-# withSommelier ? false,
 }:
 let
   # TODO: Setup setuid wrappers.
