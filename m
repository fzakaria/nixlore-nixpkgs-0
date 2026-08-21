From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endless-sky: enable strictDeps & structuredAttrs
Date: Fri, 21 Aug 2026 15:29:31 +0000
Message-ID: <555104.patch.204c0af5fb22@nixpkgs.nixlore.dev>
In-Reply-To: <555104@nixpkgs.nixlore.dev>
References: <555104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555104/commits/204c0af5fb22366ec410bde3d9d8d9b121261ac5
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
index 62fd93897ba6..f99d81a2d290 100644
--- a/pkgs/by-name/en/endless-sky/package.nix
+++ b/pkgs/by-name/en/endless-sky/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-v+0RrZqIkF849D8rmOhYS1kqeeCPRcBED+3VPSuhGF0=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   patches = lib.optionals stdenv.hostPlatform.isLinux [
     ./fixes.patch
   ];
