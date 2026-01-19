From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "shipwright: enable fetchTags (#473003)"
Date: Mon, 19 Jan 2026 23:19:37 +0000
Message-ID: <481790.patch.df96e2cfd357@nixpkgs.nixlore.dev>
In-Reply-To: <481790@nixpkgs.nixlore.dev>
References: <481790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481790/commits/df96e2cfd357bcd7972d958df4bc038ec2edab7d
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 95ba41fa4fb5e1beac1fc1caa3e18ac36ec913e7, reversing
changes made to 92feab454b1d0616f8a9218f26ae530a3a9d76b3.
---
 pkgs/by-name/sh/shipwright/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 8ea8c34e5141..86c5d68a0619 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -124,7 +124,6 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash = "sha256-kFi5yo+CGH67NU7haDAbzWCURzsUYMlRzx66XGvh0a0=";
     fetchSubmodules = true;
-    fetchTags = true;
     deepClone = true;
     postFetch = ''
       cd $out
