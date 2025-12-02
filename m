From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul: 1.21.5 -> 1.22.1
Date: Tue, 02 Dec 2025 12:33:12 +0000
Message-ID: <467105.patch.b3901f7d34eb@nixpkgs.nixlore.dev>
In-Reply-To: <467105@nixpkgs.nixlore.dev>
References: <467105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467105/commits/b3901f7d34eb978f51aa16804b7e12a469b2ce8b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hashicorp/consul/compare/v1.21.5...v1.22.1

Changelog: https://github.com/hashicorp/consul/releases/tag/v1.22.1
(cherry picked from commit cd3bcb79ce2eebeb4a071d3def899eb349cfea8e)
---
 pkgs/by-name/co/consul/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index 29c7dcb246d1..82cb4585ea55 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule rec {
   pname = "consul";
-  version = "1.21.5";
+  version = "1.22.1";
 
   # Note: Currently only release tags are supported, because they have the Consul UI
   # vendored. See
@@ -22,7 +22,7 @@ buildGoModule rec {
     owner = "hashicorp";
     repo = "consul";
     tag = "v${version}";
-    hash = "sha256-x5e0DhJ3qMh51E+bEIzl0JmH7bvdicVgOa0l1Qix9vI=";
+    hash = "sha256-WlaJtiFlfLpdMATWHPbMneCqKzNcIRJrlf5TlbZgH8U=";
   };
 
   # This corresponds to paths with package main - normally unneeded but consul
@@ -32,7 +32,7 @@ buildGoModule rec {
     "connect/certgen"
   ];
 
-  vendorHash = "sha256-PZtLz7jqtqYcBO/xrE/tE4vqNstLq9Iv20eWnW5xloQ=";
+  vendorHash = "sha256-QthyylbEkyfDPJIzIyL4u+d92MTZxIjZHBW39AZKmzo=";
 
   doCheck = false;
 
