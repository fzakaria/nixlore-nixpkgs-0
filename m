From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatcable: 1.2.1 -> 1.5.0
Date: Tue, 13 Oct 2026 14:24:44 +0000
Message-ID: <573607.patch.4a124e82e280@nixpkgs.nixlore.dev>
In-Reply-To: <573607@nixpkgs.nixlore.dev>
References: <573607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573607/commits/4a124e82e280fcf20f78379c176ab9550ab6ee8b
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/darrylmorley/whatcable/releases/tag/v1.5.0
---
 pkgs/by-name/wh/whatcable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatcable/package.nix b/pkgs/by-name/wh/whatcable/package.nix
index b8726c783c0e..ec74171916b2 100644
--- a/pkgs/by-name/wh/whatcable/package.nix
+++ b/pkgs/by-name/wh/whatcable/package.nix
@@ -10,14 +10,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whatcable";
-  version = "1.2.1";
+  version = "1.5.0";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://github.com/darrylmorley/whatcable/releases/download/v${finalAttrs.version}/WhatCable.zip";
-    hash = "sha256-znu0y7rj7HYxTs3Kr9hR44461NoROMKGX0KHsaNfAes=";
+    hash = "sha256-iiUeQSYFOwJYv3LtVygBTkA/00r4r72XlpypScMCpLM=";
   };
 
   dontPatch = true;
