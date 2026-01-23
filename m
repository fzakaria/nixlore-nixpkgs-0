From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul: 1.22.1 -> 1.22.3
Date: Fri, 23 Jan 2026 07:26:20 +0000
Message-ID: <482953.patch.5f4abc26cb3c@nixpkgs.nixlore.dev>
In-Reply-To: <482953@nixpkgs.nixlore.dev>
References: <482953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482953/commits/5f4abc26cb3cdef5dc86d46e119897a5d2dafdae
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hashicorp/consul/compare/v1.22.1...v1.22.3

Changelog: https://github.com/hashicorp/consul/releases/tag/v1.22.3
---
 pkgs/by-name/co/consul/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index 82cb4585ea55..ae4c9071df81 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule rec {
   pname = "consul";
-  version = "1.22.1";
+  version = "1.22.3";
 
   # Note: Currently only release tags are supported, because they have the Consul UI
   # vendored. See
@@ -22,7 +22,7 @@ buildGoModule rec {
     owner = "hashicorp";
     repo = "consul";
     tag = "v${version}";
-    hash = "sha256-WlaJtiFlfLpdMATWHPbMneCqKzNcIRJrlf5TlbZgH8U=";
+    hash = "sha256-DFOen+jxuRC3N5qS/oYztvigh/LN5i0nI5jUKMgBZBY=";
   };
 
   # This corresponds to paths with package main - normally unneeded but consul
@@ -32,7 +32,7 @@ buildGoModule rec {
     "connect/certgen"
   ];
 
-  vendorHash = "sha256-QthyylbEkyfDPJIzIyL4u+d92MTZxIjZHBW39AZKmzo=";
+  vendorHash = "sha256-fpuNYkApsWFl5hXHeTVOkg3uE5wqqe4/hu8fMLJM8YU=";
 
   doCheck = false;
 
