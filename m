From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stats: 3.0.21 -> 3.1.2
Date: Fri, 04 Dec 2026 10:09:09 +0000
Message-ID: <597448.patch.a0e6608199b4@nixpkgs.nixlore.dev>
In-Reply-To: <597448@nixpkgs.nixlore.dev>
References: <597448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597448/commits/a0e6608199b49754135e348bf0a540bd9c6883c3
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/exelban/stats/releases/tag/v3.1.2
Diff: https://github.com/exelban/stats/compare/v3.0.21...v3.1.2
---
 pkgs/by-name/st/stats/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index 18d4139e0cba..ef007ec81ac6 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -71,7 +71,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stats";
-  version = "3.0.21";
+  version = "3.1.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "exelban";
     repo = "Stats";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3WG3pJAnipuWA8+hcpBBsBuIXPraODXqe6bwGSX7+Zo=";
+    hash = "sha256-PnaCkua6iF9gNTkZj7GBBUy/FnmJ5W3x2rX41+4F8Yo=";
   };
 
   nativeBuildInputs = [
