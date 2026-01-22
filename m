From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vst2-sdk: set pname instead of name
Date: Thu, 22 Jan 2026 07:26:48 +0000
Message-ID: <482584.patch.f837d3fa6965@nixpkgs.nixlore.dev>
In-Reply-To: <482584@nixpkgs.nixlore.dev>
References: <482584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482584/commits/f837d3fa69657a94b3a7be73c623d5bac24c1b98
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchzip supports pname nowdays
---
 pkgs/by-name/vs/vst2-sdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vs/vst2-sdk/package.nix b/pkgs/by-name/vs/vst2-sdk/package.nix
index 373ec52d4f4a..3f7986224c77 100644
--- a/pkgs/by-name/vs/vst2-sdk/package.nix
+++ b/pkgs/by-name/vs/vst2-sdk/package.nix
@@ -2,8 +2,8 @@
   lib,
   fetchzip,
 }:
-fetchzip rec {
-  name = "vst2-sdk-${version}"; # cannot be `pname`, as `fetchzip` expects `name`
+fetchzip {
+  pname = "vst2-sdk";
   version = "2018-06-11";
   url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/vstsdk3610_11_06_2018_build_37.zip";
   hash = "sha256-TyPy8FsXWB8LRz0yr38t3d5xxAxGufAn0dsyrg1JXBA=";
