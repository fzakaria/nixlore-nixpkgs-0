From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scheherazade: 2.100 -> 4.500
Date: Fri, 24 Apr 2026 08:11:29 +0000
Message-ID: <513017.patch.0a24f020a361@nixpkgs.nixlore.dev>
In-Reply-To: <513017@nixpkgs.nixlore.dev>
References: <513017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513017/commits/0a24f020a361563dbba47cbb3b0ccf1e01962cf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scheherazade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scheherazade/package.nix b/pkgs/by-name/sc/scheherazade/package.nix
index 808e94cf0bce..002c1c5b4191 100644
--- a/pkgs/by-name/sc/scheherazade/package.nix
+++ b/pkgs/by-name/sc/scheherazade/package.nix
@@ -2,14 +2,14 @@
   lib,
   stdenvNoCC,
   fetchzip,
-  version ? "2.100",
+  version ? "4.500",
 }:
 
 let
   new = lib.versionAtLeast version "3.000";
   hash =
     {
-      "2.100" = "sha256-d2UyOOOnmE1afCwyIrM1bL3lQC7XRwh03hzetk/4V30=";
+      "4.500" = "sha256-UFBywGKFMpboDAIloRDhJihf/KMGh+O+4sIEfpGx0MU=";
       "3.300" = "sha256-LaaA6DWAE2dcwVVX4go9cJaiuwI6efYbPk82ym3W3IY=";
       "4.000" = "sha256-FhgHlHCfojIl3Y11EDYhNTmLYwQ60OrwnA9nbZbZGJE=";
       "4.300" = "sha256-djUZyBJaX6cFG4SYn+HIldNhRQ4Hg+Jt3uDfYzo9H5o=";
