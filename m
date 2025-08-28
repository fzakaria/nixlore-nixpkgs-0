From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpt4all: 3.9.0 -> 3.10.0
Date: Thu, 28 Aug 2025 21:26:23 +0000
Message-ID: <438036.patch.16709a81cadd@nixpkgs.nixlore.dev>
In-Reply-To: <438036@nixpkgs.nixlore.dev>
References: <438036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438036/commits/16709a81caddb027b2681d1da99f155082498ca3
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nomic-ai/gpt4all/compare/v3.9.0...v3.10.0

Changelog: https://github.com/nomic-ai/gpt4all/releases/tag/v3.10.0
---
 pkgs/by-name/gp/gpt4all/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
index fbc125b5e854..98d01f664f68 100644
--- a/pkgs/by-name/gp/gpt4all/package.nix
+++ b/pkgs/by-name/gp/gpt4all/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpt4all";
-  version = "3.9.0";
+  version = "3.10.0";
 
   src = fetchFromGitHub {
     fetchSubmodules = true;
-    hash = "sha256-DbMoDdP7tEku3zZiCOmPz3iHQF5acg97gd+tLKoFu/o=";
+    hash = "sha256-OAD/uSCL/3OXmYVG+iGJK4zD2s0dDaPf59DF23AbSFU=";
     owner = "nomic-ai";
     repo = "gpt4all";
     tag = "v${finalAttrs.version}";
