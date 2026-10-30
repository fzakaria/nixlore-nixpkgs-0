From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] shelfmark: enable strictDeps
Date: Fri, 30 Oct 2026 21:15:18 +0000
Message-ID: <581139.patch.c8d1f6acfc4b@nixpkgs.nixlore.dev>
In-Reply-To: <581139@nixpkgs.nixlore.dev>
References: <581139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581139/commits/c8d1f6acfc4b39f1376f019c728c43f5fba22a4c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shelfmark/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index 741fcf58f7d5..871f2d07deb7 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "shelfmark";
   inherit version src;
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     python3Packages.wrapPython
     makeWrapper
