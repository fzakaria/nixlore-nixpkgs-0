From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] knot-resolver_6: clean up
Date: Mon, 08 Dec 2025 01:32:52 +0000
Message-ID: <468844.patch.8d532083cb8b@nixpkgs.nixlore.dev>
In-Reply-To: <468844@nixpkgs.nixlore.dev>
References: <468844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468844/commits/8d532083cb8bfdd377fe84f604605b04fd401e53
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knot-resolver_6/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index 21fa65aab9fa..66d2136249ea 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -97,12 +97,10 @@ let
     ++ [
       jemalloc
       nghttp2
-    ]
-    ++ [
+      # dnstap support
       fstrm
       protobufc
-    ] # dnstap support
-    ;
+    ];
 
     mesonFlags = [
       "-Dkeyfile_default=${dns-root-data}/root.ds"
