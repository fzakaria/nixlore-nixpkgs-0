From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netbox: remove unused social-auth-core extra
Date: Tue, 10 Nov 2026 18:26:37 +0000
Message-ID: <586316.patch.0381d7f27631@nixpkgs.nixlore.dev>
In-Reply-To: <586316@nixpkgs.nixlore.dev>
References: <586316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586316/commits/0381d7f27631981e737ab62d5d574e81a721e758
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ne/netbox/package.nix b/pkgs/by-name/ne/netbox/package.nix
index 7899c0f5c7cf..c9c811c6ab7b 100644
--- a/pkgs/by-name/ne/netbox/package.nix
+++ b/pkgs/by-name/ne/netbox/package.nix
@@ -83,7 +83,6 @@ py.pkgs.buildPythonApplication (finalAttrs: {
       ]
       ++ psycopg.optional-dependencies.c
       ++ psycopg.optional-dependencies.pool
-      ++ social-auth-core.optional-dependencies.openidconnect
     )
     ++ extraBuildInputs;
 
