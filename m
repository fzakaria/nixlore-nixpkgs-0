From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] p4: move bin output first
Date: Tue, 24 Mar 2026 22:55:04 +0000
Message-ID: <503188.patch.0c92db4bba1f@nixpkgs.nixlore.dev>
In-Reply-To: <503188@nixpkgs.nixlore.dev>
References: <503188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503188/commits/0c92db4bba1f5dbc01fcbc4a4e21bcd1f5001457
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes "nix run"
---
 pkgs/by-name/p4/p4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/p4/p4/package.nix b/pkgs/by-name/p4/p4/package.nix
index 5e443e93a83a..1cf748539115 100644
--- a/pkgs/by-name/p4/p4/package.nix
+++ b/pkgs/by-name/p4/p4/package.nix
@@ -51,8 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ jam ];
 
   outputs = [
-    "out"
     "bin"
+    "out"
     "dev"
   ];
 
