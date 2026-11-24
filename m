From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatcable: 1.5.0 -> 1.5.1
Date: Tue, 24 Nov 2026 22:37:54 +0000
Message-ID: <592720.patch.188d1b39dd3b@nixpkgs.nixlore.dev>
In-Reply-To: <592720@nixpkgs.nixlore.dev>
References: <592720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592720/commits/188d1b39dd3b09f41cb21b5de538bdd5b8e2cdbd
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/darrylmorley/whatcable/releases/tag/v1.5.1
---
 pkgs/by-name/wh/whatcable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatcable/package.nix b/pkgs/by-name/wh/whatcable/package.nix
index ec74171916b2..8dc149c77a86 100644
--- a/pkgs/by-name/wh/whatcable/package.nix
+++ b/pkgs/by-name/wh/whatcable/package.nix
@@ -10,14 +10,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whatcable";
-  version = "1.5.0";
+  version = "1.5.1";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://github.com/darrylmorley/whatcable/releases/download/v${finalAttrs.version}/WhatCable.zip";
-    hash = "sha256-iiUeQSYFOwJYv3LtVygBTkA/00r4r72XlpypScMCpLM=";
+    hash = "sha256-Him5IvK0tPwcUeEOrNwXgK4scGHmU8ViSYm2vnCZSUk=";
   };
 
   dontPatch = true;
