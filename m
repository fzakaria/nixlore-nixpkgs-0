From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netbox: remove unused social-auth-core extra
Date: Thu, 12 Nov 2026 10:59:07 +0000
Message-ID: <587127.patch.28381bbc31e6@nixpkgs.nixlore.dev>
In-Reply-To: <587127@nixpkgs.nixlore.dev>
References: <587127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587127/commits/28381bbc31e6d3e52a310e3d3ac3c54562aaf131
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0381d7f27631981e737ab62d5d574e81a721e758)
---
 pkgs/by-name/ne/netbox_4_4/package.nix | 1 -
 pkgs/by-name/ne/netbox_4_5/package.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_4/package.nix b/pkgs/by-name/ne/netbox_4_4/package.nix
index d96ed7cb01d3..16b59b8a32db 100644
--- a/pkgs/by-name/ne/netbox_4_4/package.nix
+++ b/pkgs/by-name/ne/netbox_4_4/package.nix
@@ -81,7 +81,6 @@ py.pkgs.buildPythonApplication rec {
       ]
       ++ psycopg.optional-dependencies.c
       ++ psycopg.optional-dependencies.pool
-      ++ social-auth-core.optional-dependencies.openidconnect
     )
     ++ extraBuildInputs;
 
diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
index d243fe3e32df..0da35364014c 100644
--- a/pkgs/by-name/ne/netbox_4_5/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/package.nix
@@ -88,7 +88,6 @@ py.pkgs.buildPythonApplication rec {
       ]
       ++ psycopg.optional-dependencies.c
       ++ psycopg.optional-dependencies.pool
-      ++ social-auth-core.optional-dependencies.openidconnect
     )
     ++ extraBuildInputs;
 
