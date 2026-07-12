From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] davit: 0.1.13 -> 0.1.19
Date: Sun, 12 Jul 2026 17:53:15 +0000
Message-ID: <541125.patch.fe9c1e0134e0@nixpkgs.nixlore.dev>
In-Reply-To: <541125@nixpkgs.nixlore.dev>
References: <541125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541125/commits/fe9c1e0134e0c96c36c9ac2c0300293c9101ff9b
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wouterdebie/davit/compare/v0.1.13...v0.1.19

Changelog: https://github.com/wouterdebie/davit/releases/tag/v0.1.19
---
 pkgs/by-name/da/davit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/davit/package.nix b/pkgs/by-name/da/davit/package.nix
index 4a039c7a4264..4528a72444b1 100644
--- a/pkgs/by-name/da/davit/package.nix
+++ b/pkgs/by-name/da/davit/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "davit";
-  version = "0.1.13";
+  version = "0.1.19";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/wouterdebie/davit/releases/download/v${finalAttrs.version}/Davit-${finalAttrs.version}.zip";
-    hash = "sha256-x3OjT+h/dB232gw8UW1iklrjNACEi22MtyJCU8eciks=";
+    hash = "sha256-XWij8/6/3TebhWBIleiec+xEZ6ma6Yvlnw5JeTJJ0HQ=";
   };
 
   sourceRoot = ".";
