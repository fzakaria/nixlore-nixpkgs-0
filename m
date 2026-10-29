From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comrade: 0.2.2 -> 0.3.1
Date: Thu, 29 Oct 2026 19:50:52 +0000
Message-ID: <580654.patch.103fc60e5f14@nixpkgs.nixlore.dev>
In-Reply-To: <580654@nixpkgs.nixlore.dev>
References: <580654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580654/commits/103fc60e5f14277e32db3776c4efc49c9772e9c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comrade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/comrade/package.nix b/pkgs/by-name/co/comrade/package.nix
index 2bd5fb22797c..7fa59c4b7b19 100644
--- a/pkgs/by-name/co/comrade/package.nix
+++ b/pkgs/by-name/co/comrade/package.nix
@@ -15,14 +15,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "comrade";
-  version = "0.2.2";
+  version = "0.3.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dangowrt";
     repo = "comrade";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RDjjruOY5ootz5MMlIjIOaG6hngIx51mf40veADeERE=";
+    hash = "sha256-3eIqYiiiGMyvCxHJuWPLUaqZfP/9UQhpIk51KwHxml0=";
   };
 
   strictDeps = true;
